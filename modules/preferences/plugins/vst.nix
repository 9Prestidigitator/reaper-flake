{
  config,
  lib,
  pkgs,
  reaBool,
  reaEnum,
  reaperLib,
  reaperPlugins,
  ...
}: let
  inherit (lib) mkOption optionals types unique;
  inherit (reaperLib) reaperBitfield reaperPreference;

  cfg = config.programs.reaper.preferences.plugIns;

  vstPathKey =
    if pkgs.stdenv.hostPlatform.isDarwin
    then
      (
        if pkgs.stdenv.hostPlatform.isAarch64
        then "vstpath_arm64"
        else "vstpath64"
      )
    else "vstpath";

  nixPaths = optionals cfg.vst.enableNixPaths (reaperPlugins.profilePaths config.home.username ["vst" "vst3"]);

  userPaths = optionals cfg.vst.enableUserPaths (
    if pkgs.stdenv.hostPlatform.isDarwin
    then [
      "/Library/Audio/Plug-Ins/VST"
      "/Library/Audio/Plug-Ins/VST3"
      "~/Library/Audio/Plug-Ins/VST"
      "~/Library/Audio/Plug-Ins/VST3"
    ]
    else [
      "~/.vst"
      "~/.vst3"
    ]
  );

  searchPaths = unique (cfg.vst.searchPaths ++ nixPaths ++ userPaths);
in {
  options.programs.reaper.preferences.plugIns.vst = {
    scanOnStartup = reaBool "Scan new or updated VST plug-ins on startup.";
    defaultToGenericUi = reaBool "Default VST to the generic UI.";
    knobMode = reaEnum {
      enum = builtins.attrNames reaperPlugins.knobMode;
      example = "default";
      description = "VST knob mode.";
    };
    parameterAutomationNotifications = reaEnum {
      enum = builtins.attrNames reaperPlugins.parameterAutomationNotifications;
      example = "ignoreWhenClosed";
      description = "Handling of parameter automation notifications.";
    };
    doNotFlushSynthesizers = reaBool "Do not flush synthesizer plug-ins on stop/reset.";
    doNotSendNoteOffsOrPitchReset = reaBool "Do not send note-offs or pitch reset messages on stop/reset.";
    informPluginsOfOfflineRendering = reaBool "Inform plug-ins of offline rendering state.";
    bypassAudioWhileOpeningConfig = reaBool "Bypass audio while opening the plug-in configuration window.";
    uad1SynchronousMode = reaBool "Use UAD-1 synchronous mode (requires disabling anticipative FX processing).";
    allowCompleteUnload = reaBool "Allow complete unload of VST plug-ins.";

    searchPaths = mkOption {
      type = types.listOf types.str;
      default = [];
      example = ["~/Documents/vsts" "~/Downloads/vst3"];
      description = ''
        Additional VST(3) search paths written to `[reaper].vstpath` on Linux,
        `vstpath_arm64` on Apple Silicon, or `vstpath64` on Intel macOS.
        This key is always managed, but by default `mutable` is true,
        meaning paths added via REAPER's UI are preserved across
        activations by merging them with the computed list.
      '';
    };

    enableNixPaths = mkOption {
      type = types.bool;
      default = true;
      description = ''
        Whether to append VST and VST3 directories from the per-user, user, and
        system Nix profiles.
      '';
    };

    enableUserPaths = mkOption {
      type = types.bool;
      default = true;
      description = ''
        Whether to append `~/.vst` and `~/.vst3` on Linux, or the VST and VST3
        directories under `/Library/Audio/Plug-Ins` and `~/Library/Audio/Plug-Ins`
        on macOS.
      '';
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

  config.programs.reaper.ini.contributions =
    reaperPreference.contribution {
      path = "preferences.plugIns.vst.searchPaths";
      value = searchPaths;
      configured = true;
      mutable = cfg.vst.mutable;
      section = "reaper";
      key = vstPathKey;
      codec = "list";
    }
    ++ map (entry: entry // {section = "reaper";}) (reaperBitfield.contributions {
      vst_scan = [
        {
          optionPath = "preferences.plugIns.vst.scanOnStartup";
          gui = "Scan new or updated VST plug-ins on startup";
          option = cfg.vst.scanOnStartup;
          bit = 2;
          inverted = true;
        }
      ];
      vstfullstate = [
        {
          optionPath = "preferences.plugIns.vst.defaultToGenericUi";
          gui = "Default VST to the generic UI";
          option = cfg.vst.defaultToGenericUi;
          bit = 32;
        }
        {
          optionPath = "preferences.plugIns.vst.knobMode";
          gui = "VST knob mode";
          option = cfg.vst.knobMode;
          mask = 196608;
          valueFor = value: reaperPlugins.knobMode.${value};
          importValues = reaperPlugins.knobMode;
        }
        {
          optionPath = "preferences.plugIns.vst.parameterAutomationNotifications";
          gui = "Handling of parameter automation notifications";
          option = cfg.vst.parameterAutomationNotifications;
          mask = 6291456;
          valueFor = value: reaperPlugins.parameterAutomationNotifications.${value};
          importValues = reaperPlugins.parameterAutomationNotifications;
        }
        {
          optionPath = "preferences.plugIns.vst.doNotFlushSynthesizers";
          gui = "Do not flush synthesizer plug-ins on stop/reset";
          option = cfg.vst.doNotFlushSynthesizers;
          bit = 128;
        }
        {
          optionPath = "preferences.plugIns.vst.doNotSendNoteOffsOrPitchReset";
          gui = "Do not send note-offs or pitch reset messages on stop/reset";
          option = cfg.vst.doNotSendNoteOffsOrPitchReset;
          bit = 1048576;
        }
        {
          optionPath = "preferences.plugIns.vst.informPluginsOfOfflineRendering";
          gui = "Inform plug-ins of offline rendering state";
          option = cfg.vst.informPluginsOfOfflineRendering;
          bit = 256;
        }
        {
          optionPath = "preferences.plugIns.vst.bypassAudioWhileOpeningConfig";
          gui = "Bypass audio while opening the plug-in configuration window";
          option = cfg.vst.bypassAudioWhileOpeningConfig;
          bit = 512;
          inverted = true;
        }
        {
          optionPath = "preferences.plugIns.vst.uad1SynchronousMode";
          gui = "Use UAD-1 synchronous mode (requires disabling anticipative FX processing)";
          option = cfg.vst.uad1SynchronousMode;
          bit = 16;
        }
        {
          optionPath = "preferences.plugIns.vst.allowCompleteUnload";
          gui = "Allow complete unload of VST plug-ins";
          option = cfg.vst.allowCompleteUnload;
          bit = 4096;
        }
      ];
    });
}
