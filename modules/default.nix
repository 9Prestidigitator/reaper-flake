{
  config,
  lib,
  pkgs,
  wdlSource,
  ...
}: let
  inherit (lib) concatStringsSep mapAttrsToList mkEnableOption mkIf mkMerge mkOption literalExpression types optional hm optionalString;

  cfg = config.programs.reaper;
  reaperLib = import ./lib {inherit lib;};
  runtimeLibraryPath = lib.makeLibraryPath cfg.packages;
  # Darwin's procps package does not provide pgrep. Use the native BSD tool.
  pgrepCommand =
    if pkgs.stdenv.hostPlatform.isDarwin
    then "/usr/bin/pgrep"
    else lib.getExe' pkgs.procps "pgrep";

  # Base Reaper package that comes with this flake
  defaultBaseReaperPackage = pkgs.callPackage ../packages/reaper.nix {
    pythonSupport = cfg.preferences.plugIns.reascript.python.enable;
    python3 = cfg.preferences.plugIns.reascript.python.package;
    waylandSwellSupport = pkgs.stdenv.hostPlatform.isLinux && cfg.experimental.swell-wayland.enable;
    swell-wayland =
      if pkgs.stdenv.hostPlatform.isLinux
      then pkgs.callPackage ../packages/swell-wayland.nix {inherit wdlSource;}
      else null;
  };

  linkExtensions = "${pkgs.python3}/bin/python3 ${../scripts/link_extensions.py} ${lib.escapeShellArg cfg.configPath} ${extensionManifest}";

  launcher = executable: ''
    #!${pkgs.runtimeShell}
    has_cfgfile=0

    ${optionalString (cfg.packages != [] && pkgs.stdenv.hostPlatform.isLinux) ''
      # Community extensions and plug-ins may rely on libraries that are
      # not discoverable through their own RPATHs. Keep the user's existing
      # search paths after the declared Nix package libraries.
      export LD_LIBRARY_PATH=${lib.escapeShellArg runtimeLibraryPath}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}
    ''}

    for arg in "$@"; do
      case "$arg" in
        -cfgfile|--cfgfile|-cfgfile=*|--cfgfile=*)
          has_cfgfile=1
          ;;
      esac
    done

    if [ "$has_cfgfile" -eq 1 ]; then
      exec ${lib.escapeShellArg executable} "$@"
    else
      # ReaPack can only relinquish its files while REAPER is running.
      # Finish a verified handoff before the next managed launch.
      if [ -f ${lib.escapeShellArg "${cfg.configPath}/.nix-managed/extension-migration"} ]; then
        ${linkExtensions} --resume || exit 1
      fi
      exec ${lib.escapeShellArg executable} -cfgfile ${lib.escapeShellArg "${cfg.configPath}/reaper.ini"} "$@"
    fi
  '';

  # Parallel Reaper hm-package that uses the home-managed configuration
  # directory by default
  homeWrappedReaperPackage = pkgs.symlinkJoin {
    name = "${cfg.basePackage.pname or "REAPER"}-config-wrapper";
    paths = [cfg.basePackage];
    postBuild = ''
      mkdir -p "$out/bin"
      rm -f "$out/bin/reaper"
      cat > "$out/bin/reaper" <<'EOF'
      ${launcher "${cfg.basePackage}/bin/reaper"}
      EOF
      chmod +x "$out/bin/reaper"
      ${optionalString pkgs.stdenv.hostPlatform.isDarwin ''
        rm -rf "$out/Applications/Reaper.app"
        app="$out/Applications/REAPER (flake).app"
        mkdir -p "$app/Contents/MacOS"
        ln -s ${lib.escapeShellArg "${cfg.basePackage}/Applications/Reaper.app/Contents/Resources"} "$app/Contents/Resources"
        ${pkgs.python3}/bin/python3 - ${lib.escapeShellArg "${cfg.basePackage}/Applications/Reaper.app/Contents/Info.plist"} "$app/Contents/Info.plist" <<'PY'
        import plistlib
        import sys

        with open(sys.argv[1], "rb") as source:
            info = plistlib.load(source)
        info.update(
            CFBundleIdentifier="com.cockos.reaper.reaper-flake",
            CFBundleName="REAPER (flake)",
            CFBundleDisplayName="REAPER (flake)",
            CFBundleExecutable="REAPER",
        )
        with open(sys.argv[2], "wb") as target:
            plistlib.dump(info, target)
        PY
        cat > "$app/Contents/MacOS/REAPER" <<'EOF'
        ${launcher "${cfg.basePackage}/Applications/Reaper.app/Contents/MacOS/REAPER"}
        EOF
        chmod +x "$app/Contents/MacOS/REAPER"
      ''}
    '';
    meta = cfg.basePackage.meta or {};
  };

  enabledExtensions = lib.filterAttrs (_: ext: ext.enable && ext.package != null) cfg.extensions;
  extensionManifest = pkgs.writeText "reaper-extensions.json" (builtins.toJSON {
    store = builtins.storeDir;
    requested = let
      reapack = cfg.extensions.reapack;
    in
      if reapack.enable && reapack.packages != null
      then map (pkg: "${pkg.repository}\t${pkg.category}\t${pkg.name}") reapack.packages
      else null;
    reserved = builtins.attrNames (cfg.resourceFiles.files // cfg.resourceLinks.files // cfg.lineFiles.generatedFiles);
    packages =
      mapAttrsToList (key: ext: {
        root = toString ext.package;
        name = key;
        paths =
          if key == "sws"
          then ["UserPlugins" "Scripts"]
          else if key == "reapack"
          then ["UserPlugins"]
          else ext.package.resourcePaths or (throw "programs.reaper.extensions.${key}.package must expose passthru.resourcePaths");
      })
      enabledExtensions;
  });

  currentFilePredicate = fileNames:
    concatStringsSep "\n" (map (fileName: ''
        [ "$file_name" = ${lib.escapeShellArg fileName} ] && return 0
      '')
      fileNames);
in {
  imports = [
    ./ini.nix
    ./line-files.nix

    ./resources.nix
    ./swell.nix
    ./themes.nix

    ./actions.nix
    ./menus.nix

    ./extensions/sws.nix
    ./extensions/reascript.nix
    ./extensions/reapack-schema.nix
    ./extensions/reapack.nix

    ./layout
    ./windows.nix

    ./preferences/general
    ./preferences/project
    ./preferences/audio
    ./preferences/appearance
    ./preferences/editing-behavior
    ./preferences/media
    ./preferences/plugins
    ./preferences/control-osc-web.nix
  ];

  options.programs.reaper = {
    enable = mkEnableOption ''
      Declarative configuration options for the digital audio workstation REAPER.
    '';

    package = mkOption {
      type = types.package;
      default = homeWrappedReaperPackage;
      defaultText = literalExpression ''
        config.programs.reaper.basePackage wrapper that launches REAPER with
        -cfgfile config.programs.reaper.configPath/reaper.ini unless -cfgfile is
        supplied
      '';
      description = "REAPER package that is installed to home.packages.";
    };

    basePackage = mkOption {
      type = types.package;
      default = defaultBaseReaperPackage;
      defaultText = literalExpression ''
        inputs.reaper-flake.packages.${pkgs.system}.reaper.override {
          pythonSupport = config.programs.reaper.preferences.plugIns.reascript.python.enable;
          python3 = config.programs.reaper.preferences.plugIns.reascript.python.package;
        }
      '';
      description = "Unwrapped REAPER package to use.";
    };

    packages = mkOption {
      type = types.listOf types.package;
      default = [];
      example = literalExpression "[ pkgs.gtk3 pkgs.libpng ]";
      description = ''
        Linux-only: Nix packages whose library directories are added to REAPER's dynamic
        library search path by the installed wrapper. This is useful for
        community extensions and plug-ins that require libraries such as
        GTK or libpng but do not provide a usable RPATH themselves. Existing
        `LD_LIBRARY_PATH` values are preserved after
        these libraries. The packages are not added to REAPER's executable
        `PATH`. This option is ignored on macOS.
      '';
    };

    # Want to put the default path in a place that doesn't automatically overwrite the original REAPER configuration path
    configPath = mkOption {
      type = types.str;
      default = "${config.xdg.configHome}/reaper-flake";
      defaultText = literalExpression ''"''${config.xdg.configHome}/reaper-flake"'';
    };

    installPackage = mkOption {
      type = types.bool;
      default = true;
      description = ''
        Install `programs.reaper.package` into `home.packages`; useful outside
        NixOS system package management.
      '';
    };

    stockResources.enable = mkOption {
      type = types.bool;
      default = true;
      description = ''
        Whether to seed REAPER's stock first-run resources from
        `$out/opt/REAPER/InstallData`.
      '';
    };

    activation.allowRunning = mkOption {
      type = types.bool;
      default = false;
      description = ''
        Allow Home Manager activation to modify the REAPER resource directory
        while REAPER is running. Disabled by default because REAPER can
        overwrite
        activated configuration with its in-memory state when it exits.
      '';
    };

    experimental.reaimgui-wayland.enable = mkEnableOption "the experimental Wayland build of the bundled ReaImGui extension on Linux";
    experimental.swell-wayland.enable = mkEnableOption "experimental native-Wayland SWELL support on Linux";
  };

  config = mkMerge [
    {
      _module.args.reaperLib = reaperLib;
      _module.args.reaperOptions = reaperLib.reaperOptions;
      _module.args.reaBool = reaperLib.reaBool;
      _module.args.reaEnum = reaperLib.reaEnum;
      _module.args.reaperBitfield = reaperLib.reaperBitfield;
      _module.args.reaperCodecs = reaperLib.reaperCodecs;
      _module.args.reaperPreference = reaperLib.reaperPreference;
      _module.args.reaperLayout = reaperLib.reaperLayout;
      _module.args.reaperMenus = reaperLib.reaperMenus;
      _module.args.reaperWindows = reaperLib.reaperWindows;
      _module.args.reaperMouse = reaperLib.reaperMouse;
      _module.args.reaperActions = reaperLib.reaperActions;
      _module.args.reaperGeneral = reaperLib.reaperGeneral;
      _module.args.reaperProject = reaperLib.reaperProject;
      _module.args.reaperAudio = reaperLib.reaperAudio;
      _module.args.reaperAppearance = reaperLib.reaperAppearance;
      _module.args.reaperEditingBehavior = reaperLib.reaperEditingBehavior;
      _module.args.reaperMedia = reaperLib.reaperMedia;
      _module.args.reaperPlugins = reaperLib.reaperPlugins;
      _module.args.reaperControlOscWeb = reaperLib.reaperControlOscWeb;
    }
    (mkIf cfg.enable {
      home = {
        packages = optional cfg.installPackage cfg.package;

        activation.reaper = hm.dag.entryAfter ["writeBoundary"] ''
          run ${pkgs.writeShellScript "activate-reaper" ''
            set -euo pipefail

            reaper_resource_path=${lib.escapeShellArg cfg.configPath}

            if [ ${
              if cfg.activation.allowRunning
              then "1"
              else "0"
            } -eq 0 ] && ${pkgs.runtimeShell} ${../scripts/reaper-is-running.sh} ${pgrepCommand}; then
              echo "Refusing to activate REAPER configuration while REAPER is running." >&2
              echo "Close REAPER and retry, or set programs.reaper.activation.allowRunning = true to override this safety check." >&2
              exit 1
            fi

            ${optionalString (pkgs.stdenv.hostPlatform.isDarwin && cfg.preferences.general.advancedUiSystemTweaks.allowMacosDarkMode != null) ''
              # Apply to both CLI/base-app and Finder/Spotlight launches.
              /usr/bin/defaults write com.cockos.reaper NSRequiresAquaSystemAppearance -bool ${lib.boolToString (!cfg.preferences.general.advancedUiSystemTweaks.allowMacosDarkMode)}
              /usr/bin/defaults write com.cockos.reaper.reaper-flake NSRequiresAquaSystemAppearance -bool ${lib.boolToString (!cfg.preferences.general.advancedUiSystemTweaks.allowMacosDarkMode)}
            ''}

            mkdir -p "$reaper_resource_path"
            mkdir -p "$reaper_resource_path/.nix-managed"
            install -m 0644 ${lib.escapeShellArg cfg.ini.generatedSchemaFile} "$reaper_resource_path/.nix-managed/reaper-flake-schema.json"

            # Seeds initial REAPER resource path by copying files that are not
            # present in configured resource path.
            copy_seed_tree() {
              src=$1
              dst=$2

              [ -d "$src" ] || return 0
              mkdir -p "$dst"

              find "$src" -mindepth 1 -print | while IFS= read -r src_path; do
                rel_path=''${src_path#"$src"/}
                dst_path="$dst/$rel_path"

                if [ -d "$src_path" ]; then
                  mkdir -p "$dst_path"
                elif [ -e "$dst_path" ] && [ ! -L "$dst_path" ]; then
                  :
                else
                  mkdir -p "$(dirname "$dst_path")"
                  install -m 0644 "$src_path" "$dst_path"
                fi
              done
            }

            ${optionalString cfg.stockResources.enable ''
              copy_seed_tree ${lib.escapeShellArg "${cfg.package}/opt/REAPER/InstallData"} "$reaper_resource_path"
            ''}

            ${linkExtensions}

            write_ini() {
              file_name=$1
              payload=$2
              target_ini="$reaper_resource_path/$file_name"
              state_ini="$reaper_resource_path/.nix-managed/$file_name"
              mkdir -p "$(dirname "$target_ini")" "$(dirname "$state_ini")"
              ${cfg.ini.writerPackage}/bin/write-config "$target_ini" "$state_ini" "$payload"
            }

            merge_line_file() {
              file_name=$1
              generated_lines=$2
              target_file="$reaper_resource_path/$file_name"
              state_file="$reaper_resource_path/.nix-managed/$file_name"
              tmp_without_old="$(mktemp)"
              tmp_merged="$(mktemp)"

              mkdir -p "$(dirname "$target_file")" "$(dirname "$state_file")"
              if [ ! -e "$target_file" ]; then
                touch "$target_file"
              fi

              if [ -e "$state_file" ]; then
                remove_managed_line_file_entries "$file_name" "$state_file" "$target_file" "$tmp_without_old"
              else
                cp "$target_file" "$tmp_without_old"
              fi

              ${pkgs.gawk}/bin/awk 'FNR == NR { seen[$0] = 1; print; next } !($0 in seen) { seen[$0] = 1; print }' "$tmp_without_old" "$generated_lines" > "$tmp_merged"
              install -m 0644 "$tmp_merged" "$target_file"
              install -m 0644 "$generated_lines" "$state_file"
              rm -f "$tmp_without_old" "$tmp_merged"
            }

            remove_managed_line_file_entries() {
              file_name=$1
              state_file=$2
              target_file=$3
              output_file=$4

              if [ "$file_name" = "reaper-env-colors.ini" ]; then
                # REAPER rewrites the list with CRLF when preferences are saved.
                ${pkgs.gawk}/bin/awk '
                  { line = $0; sub(/\r$/, "", line) }
                  ARGIND == 1 { old[line] = 1; next }
                  !(line in old)
                ' "$state_file" "$target_file" > "$output_file"
              elif [ "$file_name" = "reaper-kb.ini" ]; then
                ${pkgs.gawk}/bin/awk '
                  # REAPER can rewrite comments, whitespace and line endings.
                  # Keep the command in the identity to preserve manual rebindings.
                  function keyId(    section) {
                    section = $5
                    sub(/\r$/, "", section)
                    return $2 SUBSEP $3 SUBSEP $4 SUBSEP section
                  }
                  ARGIND == 1 {
                    old[$0] = 1
                    if ($1 == "SCR") oldScr[$3, $4] = 1
                    if ($1 == "ACT") oldAct[$3, $4] = 1
                    if ($1 == "KEY" && NF >= 5) oldKey[keyId()] = 1
                    next
                  }
                  ($0 in old) { next }
                  $1 == "SCR" && (($3, $4) in oldScr) { next }
                  $1 == "ACT" && (($3, $4) in oldAct) { next }
                  $1 == "KEY" && NF >= 5 && (keyId() in oldKey) { next }
                  { print }
                ' "$state_file" "$target_file" > "$output_file"
              else
                ${pkgs.gawk}/bin/awk 'FNR == NR { old[$0] = 1; next } !($0 in old)' "$state_file" "$target_file" > "$output_file"
              fi
            }

            is_current_ini_file() {
              file_name=$1
              ${currentFilePredicate (builtins.attrNames cfg.ini.generatedPayloadFiles)}
              return 1
            }

            is_current_line_file() {
              file_name=$1
              ${currentFilePredicate (builtins.attrNames cfg.lineFiles.generatedFiles)}
              return 1
            }

            ${concatStringsSep "\n" (mapAttrsToList (fileName: payload: ''
                write_ini ${lib.escapeShellArg fileName} ${lib.escapeShellArg payload}
              '')
              cfg.ini.generatedPayloadFiles)}

            ${concatStringsSep "\n" (mapAttrsToList (fileName: generatedFile: ''
                merge_line_file ${lib.escapeShellArg fileName} ${lib.escapeShellArg generatedFile}
              '')
              cfg.lineFiles.generatedFiles)}

            cleanup_stale_ini_files() {
              state_root="$reaper_resource_path/.nix-managed"
              [ -d "$state_root" ] || return 0

              find "$state_root" -type f -name '*.ini' -print | while IFS= read -r state_ini; do
                rel_path=''${state_ini#"$state_root"/}

                case "$rel_path" in reaper-kb.ini|reaper-env-colors.ini) continue ;; esac
                is_current_ini_file "$rel_path" && continue

                target_ini="$reaper_resource_path/$rel_path"
                if [ ! -e "$target_ini" ]; then
                  rm -f "$state_ini"
                  continue
                fi

                ${cfg.ini.writerPackage}/bin/write-config "$target_ini" "$state_ini" ${lib.escapeShellArg cfg.ini.emptyPayloadFile} --remove-empty-state
              done
            }

            cleanup_stale_line_files() {
              state_root="$reaper_resource_path/.nix-managed"
              [ -d "$state_root" ] || return 0

              find "$state_root" -type f -print | while IFS= read -r state_file; do
                rel_path=''${state_file#"$state_root"/}

                case "$rel_path" in
                  reaper-flake-schema.json|extension-links.json|extension-migration) continue ;;
                  reaper-kb.ini|reaper-env-colors.ini) ;;
                  *.ini) continue ;;
                esac

                is_current_line_file "$rel_path" && continue

                target_file="$reaper_resource_path/$rel_path"
                if [ -e "$target_file" ]; then
                  tmp_without_old="$(mktemp)"
                  remove_managed_line_file_entries "$rel_path" "$state_file" "$target_file" "$tmp_without_old"
                  install -m 0644 "$tmp_without_old" "$target_file"
                  rm -f "$tmp_without_old"
                fi

                rm -f "$state_file"
              done
            }

            cleanup_stale_ini_files
            cleanup_stale_line_files

            install_resource_file() {
              file_name=$1
              source_file=$2
              target_file="$reaper_resource_path/$file_name"

              mkdir -p "$(dirname "$target_file")"
              install -m 0644 "$source_file" "$target_file"
            }

            link_resource_file() {
              file_name=$1
              source_file=$2
              backup_extension=$3
              target_file="$reaper_resource_path/$file_name"

              mkdir -p "$(dirname "$target_file")"
              if [ -e "$target_file" ] && [ ! -L "$target_file" ]; then
                if [ ! -f "$target_file" ]; then
                  echo "Refusing to replace existing non-regular REAPER resource: $target_file" >&2
                  exit 1
                elif [ -n "$backup_extension" ]; then
                  backup_file="$target_file.$backup_extension"
                  if [ -e "$backup_file" ]; then
                    echo "Refusing to overwrite existing REAPER resource backup: $backup_file" >&2
                    exit 1
                  fi
                  mv "$target_file" "$backup_file"
                else
                  echo "Refusing to replace existing non-symlink REAPER resource: $target_file" >&2
                  exit 1
                fi
              fi

              ln -sfn "$source_file" "$target_file"
            }

            ${concatStringsSep "\n" (mapAttrsToList (fileName: generatedFile: ''
                install_resource_file ${lib.escapeShellArg fileName} ${lib.escapeShellArg generatedFile}
              '')
              cfg.resourceFiles.files)}

            ${concatStringsSep "\n" (mapAttrsToList (fileName: sourceFile: ''
                link_resource_file ${lib.escapeShellArg fileName} ${lib.escapeShellArg sourceFile} ${lib.escapeShellArg (
                  if cfg.resourceLinks.backupFileExtension == null
                  then ""
                  else cfg.resourceLinks.backupFileExtension
                )}
              '')
              cfg.resourceLinks.files)}
          ''}
        '';
      };
    })
  ];
}
