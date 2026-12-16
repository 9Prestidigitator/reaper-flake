{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.programs.reaper;
  extensions = cfg.extensions;
  system = pkgs.stdenv.hostPlatform.system;
  native = {
    reaimgui = {
      name = "ReaImGui";
      package = pkgs.callPackage ../../packages/reaimgui.nix {};
      reapackName = "reaper_imgui.ext";
    };
    jsReaScriptAPI = {
      name = "js_ReaScriptAPI";
      package = pkgs.callPackage ../../packages/js-reascriptapi.nix {};
      reapackName = "js_ReaScriptAPI.ext";
    };
  };

  requested = lib.filterAttrs (key: _: extensions.${key}.enable) native;
  available = lib.filterAttrs (key: _: extensions.${key}.package != null) requested;

  linksFor = key: _: let
    ext = extensions.${key};
  in
    lib.genAttrs (ext.package.resourcePaths or (throw "programs.reaper.extensions.${key}.package must expose passthru.resourcePaths"))
    (path: "${ext.package}/${path}");
  links = lib.concatMapAttrs linksFor available;

  extensionAssertion = _: spec: let
    reapack = extensions.reapack;
    duplicate =
      reapack.enable
      && reapack.packages != null
      && lib.any (pkg:
        pkg.repository == "ReaTeam Extensions" && pkg.category == "API" && pkg.name == spec.reapackName)
      reapack.packages;
  in {
    assertion = !duplicate;
    message = "Remove ${spec.reapackName} from extensions.reapack.packages before enabling native ${spec.name}.";
  };
in {
  options.programs.reaper.extensions =
    lib.mapAttrs (_: spec: {
      enable = lib.mkEnableOption "the native ${spec.name} extension";
      package = lib.mkOption {
        type = lib.types.nullOr lib.types.package;
        default =
          if lib.meta.availableOn pkgs.stdenv.hostPlatform spec.package
          then spec.package
          else null;
        defaultText = "The bundled ${spec.name} package when available, otherwise null.";
        description = ''
          Native ${spec.name} package. Its resourcePaths attribute lists files
          relative to the package root and REAPER resource directory.
        '';
      };
    })
    native;

  config = lib.mkIf cfg.enable {
    warnings =
      lib.mapAttrsToList (key: spec: "Skipping ${spec.name} on ${system} because no package is available. To use a custom build, set programs.reaper.extensions.${key}.package.")
      (builtins.removeAttrs requested (builtins.attrNames available));
    assertions = lib.mapAttrsToList extensionAssertion available;
    programs.reaper.resourceLinks.files = links;

    # Mirror the links we installed so disabling an extension cannot remove
    # a file or symlink the user has since replaced.
    home.activation.reaperReaScriptExtensions = lib.hm.dag.entryAfter ["reaper"] ''
      run ${pkgs.writeShellScript "track-reascript-extensions" ''
        set -euo pipefail
        root=${lib.escapeShellArg cfg.configPath}
        state="$root/.nix-managed/reascript-links"
        if [ -d "$state" ]; then
          find "$state" -type l -print0 | while IFS= read -r -d "" old; do
            path=''${old#"$state"/}
            ${lib.optionalString (links != {}) ''
          case "$path" in
            ${lib.concatMapStringsSep "|" lib.escapeShellArg (builtins.attrNames links)}) continue ;;
          esac
        ''}
            if [ -L "$root/$path" ] && [ "$(readlink "$root/$path")" = "$(readlink "$old")" ]; then
              rm -- "$root/$path"
            fi
            rm -- "$old"
          done
        fi
        ${lib.concatStringsSep "\n" (lib.mapAttrsToList (path: source: ''
            mkdir -p "$state"/${lib.escapeShellArg (dirOf path)}
            ln -sfn ${lib.escapeShellArg source} "$state"/${lib.escapeShellArg path}
          '')
          links)}
      ''}
    '';
  };
}
