{
  source,
  bridgePkgs,
}: {
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib) mkOption types;
  cfg = config.programs.yabridge;
  supported = pkgs.stdenv.hostPlatform.system == "x86_64-linux";
  stable = cfg.variant == "stable";
  suffix =
    if stable
    then ""
    else "-${cfg.variant}";
  packages = import ../../packages/yabridge {
    pkgs = bridgePkgs;
    inherit source;
    wine = cfg.wine.package;
    stableWine = cfg.wine.package;
    inherit (cfg) extraPatches pullRequests;
  };
  option = type: default: description: mkOption {inherit type default description;};
  absolute = types.addCheck types.str (lib.hasPrefix "/");
  paths = types.listOf types.str;
  winetricksOption = option (types.listOf (types.addCheck (types.strMatching "[A-Za-z0-9][A-Za-z0-9_.+-]*") (verb: lib.toLower verb != "annihilate"))) [] "Winetricks verbs to install in order during activation. Removing a verb leaves it installed.";
  prefixOptions = {
    winetricks = winetricksOption;
    path = mkOption {
      type = absolute;
      description = "Absolute Wine prefix directory.";
    };
    pluginPaths = option paths cfg.pluginPaths "Absolute plugin directories or paths relative to this prefix.";
    initialize = lib.mkEnableOption "initializing this prefix with wineboot if absent";
  };
  prefixes =
    if cfg.prefixes == {}
    then {
      default = {
        path = cfg.wine.prefix;
        inherit (cfg) pluginPaths;
        inherit (cfg.wine) initialize winetricks;
      };
    }
    else cfg.prefixes;
  provision = lib.any (prefix: prefix.winetricks != []) (builtins.attrValues prefixes);
  spec = pkgs.writeText "yabridge.json" (builtins.toJSON {
    state = "${config.xdg.stateHome}/yabridge/managed.json";
    inherit prefixes;
    bridgeLib = "${cfg.package}/lib";
    configHome = config.xdg.configHome;
    desktop = cfg.runner.desktop.enable;
    inherit (cfg) sync managePluginPathsExclusively;
    inherit (cfg.runner) autoSync;
    winetricks = cfg.runner.winetricks.enable;
  });
  python = pkgs.python3.withPackages (ps: [ps.tomlkit]);
  runner = pkgs.callPackage ./runner.nix {
    inherit cli spec;
    python3 = python;
    wine = cfg.wine.package;
    withWinetricks = cfg.runner.winetricks.enable;
    withDesktop = cfg.runner.desktop.enable;
  };
  toml = pkgs.formats.toml {};
  patterns = builtins.attrNames cfg.settings;
  order = lib.unique (cfg.settingsOrder ++ (lib.remove "*" patterns) ++ lib.optional (cfg.settings ? "*") "*");
  settingsFile = pkgs.concatText "yabridge.toml" (map (pattern: toml.generate "rule.toml" {${pattern} = cfg.settings.${pattern};}) (builtins.filter (p: cfg.settings ? ${p}) order));
  # Keep activation and interactive sync in the same writable directories.
  cli = pkgs.writeShellScriptBin "yabridgectl" ''
    unset LXVST_PATH VST_PATH VST3_PATH CLAP_PATH
    export NIX_PROFILES="''${NIX_PROFILES:-} ${cfg.package}"
    export PATH="${lib.makeBinPath [cfg.package cfg.wine.package]}:$PATH"
    if [[ "''${1-}" == sync ]]; then
      shift
      export XDG_CONFIG_HOME="''${XDG_CONFIG_HOME:-$HOME/.config}"
      exec ${pkgs.python3}/bin/python3 ${./prune.py} ${spec} ${cfg.ctlPackage}/bin/yabridgectl "$@"
    fi
    exec ${cfg.ctlPackage}/bin/yabridgectl "$@"
  '';
  activation = pkgs.writeShellScript "activate-yabridge" ''
    set -eu
    export PATH="${lib.makeBinPath ([cli cfg.wine.package pkgs.coreutils] ++ lib.optional provision pkgs.winetricks)}:$PATH"
    export XDG_CONFIG_HOME=${lib.escapeShellArg config.xdg.configHome}
    exec ${python}/bin/python3 ${./activate.py} ${spec}
  '';
in {
  key = "reaper-flake/yabridge";
  options.programs.yabridge = {
    enable = lib.mkEnableOption "user-wide yabridge for Windows audio plugins";
    variant = option (types.enum ["stable" "git" "experimental" "ara"]) "git" "Bridge and CLI variant.";
    pullRequests = option (types.listOf (types.enum (map lib.toInt (builtins.attrNames (bridgePkgs.callPackage ../../packages/yabridge/prs.nix {}))))) [] "Additional pinned upstream PRs.";
    extraPatches = option (types.listOf types.path) [] "Additional bridge patches applied after upstream PRs.";
    package = option types.package packages."yabridge${suffix}" "Bridge package.";
    ctlPackage = option types.package packages."yabridgectl${suffix}" "Matching yabridgectl package.";
    wine = {
      install = option types.bool true "Add the selected Wine package to the user profile. The bridge, CLI and prefix initialization always use wine.package internally.";
      package = option types.package (
        if stable
        then bridgePkgs.wineWow64Packages.yabridge
        else bridgePkgs.wineWow64Packages.staging
      ) "Wine build used for the bridge and prefix tools.";
      prefix = option absolute "${config.home.homeDirectory}/.wine" "Default prefix when no named prefixes are configured.";
      initialize = lib.mkEnableOption "initialization of the default prefix";
      winetricks = winetricksOption;
    };
    prefixes = option (types.attrsOf (types.submodule {options = prefixOptions;})) {} "Named prefixes replacing the default prefix.";
    managePluginPathsExclusively = lib.mkEnableOption "unregistering all plugin directories outside the configured paths during activation, including manually registered directories";
    pluginPaths = option paths ["drive_c/Program Files/VstPlugins" "drive_c/Program Files/Steinberg/VstPlugins" "drive_c/Program Files/Common Files/VST2" "drive_c/Program Files/Common Files/VST3" "drive_c/Program Files/Common Files/CLAP"] "Plugin directories to register even when absent, absolute or relative to each prefix.";
    runner = {
      enable = option types.bool true "Install yabridge-run and shell completions.";
      autoSync = lib.mkEnableOption "syncing after successful EXE, MSI and CMD runs";
      winetricks.enable = lib.mkEnableOption "Winetricks inside yabridge-run";
      desktop.enable = lib.mkEnableOption "a graphical prefix picker and installer desktop entry";
    };
    sync = {
      enable = option types.bool true "Sync registered plugins during activation.";
      force = lib.mkEnableOption "rewriting unchanged wrappers";
      prune = lib.mkEnableOption "removal of verified orphaned centralized yabridge wrappers after successful sync";
    };
    settings = option (types.attrsOf toml.type) {} "Plugin glob patterns mapped to yabridge TOML options.";
    settingsOrder = option (types.listOf types.str) [] "Patterns to write first, in match order. Remaining patterns sort alphabetically with * last.";
  };
  config = lib.mkIf (supported && cfg.enable) {
    assertions = [
      {
        assertion = !stable || (cfg.pullRequests == [] && cfg.extraPatches == []);
        message = "yabridge patches require a master-based variant.";
      }
      {
        assertion = lib.all (p: builtins.elem p patterns) cfg.settingsOrder;
        message = "yabridge.settingsOrder contains an unknown pattern.";
      }
    ];
    home.packages = [cfg.package cli] ++ lib.optional cfg.wine.install cfg.wine.package ++ lib.optional cfg.runner.enable runner;
    home.file = lib.mkIf (cfg.settings != {}) (lib.genAttrs (map (dir: "${dir}/yabridge/yabridge.toml") [".vst" ".vst3" ".clap"]) (_: {source = settingsFile;}));
    home.activation.yabridge = lib.hm.dag.entryAfter ["writeBoundary" "linkGeneration"] ''
      run ${activation}
    '';
  };
}
