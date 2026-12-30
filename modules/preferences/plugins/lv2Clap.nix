{
  config,
  lib,
  pkgs,
  reaBool,
  reaperLib,
  reaperPlugins,
  ...
}: let
  inherit
    (lib)
    mkOption
    optionals
    types
    unique
    ;
  inherit (reaperLib) reaperBitfield reaperPreference;

  cfg = config.programs.reaper.preferences.plugIns;
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin;
  clapPathKey = "clap_path_${
    if isDarwin
    then "macos"
    else "linux"
  }-${pkgs.stdenv.hostPlatform.qemuArch}";
  lv2PathKey =
    if isDarwin
    then "lv2path_mac"
    else "lv2path_linux";

  nixClapPaths = optionals cfg.clap.enableNixPaths (
    reaperPlugins.profilePaths config.home.username ["clap"]
  );

  nixLv2Paths = optionals cfg.lv2.enableNixPaths (
    reaperPlugins.profilePaths config.home.username ["lv2"]
  );

  userClapPaths = optionals cfg.clap.enableUserPaths ((
      if isDarwin
      then [
        "/Library/Audio/Plug-Ins/CLAP"
        "~/Library/Audio/Plug-Ins/CLAP"
      ]
      else [
        "/usr/local/lib/clap"
        "/usr/lib/clap"
        "~/.clap"
      ]
    )
    ++ ["%CLAP_PATH%"]);

  userLv2Paths = optionals cfg.lv2.enableUserPaths ((
      if isDarwin
      then [
        "/Library/Audio/Plug-Ins/LV2"
        "~/Library/Audio/Plug-Ins/LV2"
      ]
      else [
        "/usr/lib/lv2"
        "/usr/local/lib/lv2"
        "~/.lv2"
      ]
    )
    ++ ["%LV2_PATH%"]);

  clapSearchPaths = unique (cfg.clap.searchPaths ++ nixClapPaths ++ userClapPaths);
  lv2SearchPaths = unique (cfg.lv2.searchPaths ++ nixLv2Paths ++ userLv2Paths);
in {
  options.programs.reaper.preferences.plugIns = {
    lv2 = {
      appendMono = reaBool "Append (Mono) for plug-ins with single input/output.";
      appendChannelCount = reaBool "Append (Xch) for plug-ins with non-stereo I/O.";
      appendMidi = reaBool "Append (MIDI) for plug-ins with no audio I/O.";
      appendMaintainerName = reaBool "Append the maintainer name to LV2 plug-in names.";

      searchPaths = mkOption {
        type = types.listOf types.str;
        default = [];
        example = ["~/.lv2"];
        description = ''
          Additional LV2 search paths written to `[reaper].lv2path_mac` on macOS
          or `[reaper].lv2path_linux` on Linux.
          This key is always managed, but by default `mutable` is true,
          meaning paths added via REAPER's UI are preserved across
          activations by merging them with the computed list.
        '';
      };

      enableNixPaths = mkOption {
        type = types.bool;
        default = true;
        description = ''
          Whether to append LV2 directories from the per-user, user, and system
          Nix profiles.
        '';
      };

      enableUserPaths = mkOption {
        type = types.bool;
        default = true;
        description = "Whether to append the platform-specific LV2 paths (/Library/Audio/Plug-Ins/LV2 and ~/Library/Audio/Plug-Ins/LV2 on macOS), including %LV2_PATH%.";
      };

      mutable = mkOption {
        type = types.bool;
        default = true;
        description = ''
          Whether to merge the computed search paths with the existing on-disk
          value instead of replacing it. When true, paths added via REAPER's UI
          are preserved across activations. When false, the INI key is
          overwritten on every activation. Only supported for list-valued
          preferences.
        '';
      };
    };

    clap = {
      searchPaths = mkOption {
        type = types.listOf types.str;
        default = [];
        example = ["~/.clap"];
        description = ''
          Additional CLAP search paths written to `[reaper].clap_path_macos-<arch>`
          on macOS or `[reaper].clap_path_linux-<arch>` on Linux.
          This key is always managed, but by default `mutable` is true,
          meaning paths added via REAPER's UI are preserved across
          activations by merging them with the computed list.
        '';
      };

      enableNixPaths = mkOption {
        type = types.bool;
        default = true;
        description = ''
          Whether to append CLAP directories from the per-user, user, and system
          Nix profiles.
        '';
      };

      enableUserPaths = mkOption {
        type = types.bool;
        default = true;
        description = "Whether to append the platform-specific CLAP paths (/Library/Audio/Plug-Ins/CLAP and ~/Library/Audio/Plug-Ins/CLAP on macOS), including %CLAP_PATH%.";
      };

      mutable = mkOption {
        type = types.bool;
        default = true;
        description = ''
          Whether to merge the computed search paths with the existing on-disk
          value instead of replacing it. When true, paths added via REAPER's UI
          are preserved across activations. When false, the INI key is
          overwritten on every activation. Only supported for list-valued
          preferences.
        '';
      };
    };
  };

  config.programs.reaper.ini.contributions =
    reaperPreference.contributions [
      {
        path = "preferences.plugIns.clap.searchPaths";
        value = clapSearchPaths;
        configured = true;
        mutable = cfg.clap.mutable;
        section = "reaper";
        key = clapPathKey;
        codec = "list";
      }
      {
        path = "preferences.plugIns.lv2.searchPaths";
        value = lv2SearchPaths;
        configured = true;
        mutable = cfg.lv2.mutable;
        section = "reaper";
        key = lv2PathKey;
        codec = "list";
      }
    ]
    ++ map (entry: entry // {section = "reaper";}) (reaperBitfield.contributions {
      lv2_opts = [
        {
          optionPath = "preferences.plugIns.lv2.appendMono";
          gui = "Append (Mono) for plug-ins with single input/output";
          option = cfg.lv2.appendMono;
          bit = 1;
          inverted = true;
        }
        {
          optionPath = "preferences.plugIns.lv2.appendChannelCount";
          gui = "Append (Xch) for plug-ins with non-stereo I/O";
          option = cfg.lv2.appendChannelCount;
          bit = 2;
          inverted = true;
        }
        {
          optionPath = "preferences.plugIns.lv2.appendMidi";
          gui = "Append (MIDI) for plug-ins with no audio I/O";
          option = cfg.lv2.appendMidi;
          bit = 8;
          inverted = true;
        }
        {
          optionPath = "preferences.plugIns.lv2.appendMaintainerName";
          gui = "Append the maintainer name to LV2 plug-in names";
          option = cfg.lv2.appendMaintainerName;
          bit = 4;
          inverted = true;
        }
      ];
    });
}
