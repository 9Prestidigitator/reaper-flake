{
  config,
  lib,
  reaBool,
  reaperLib,
  ...
}: let
  inherit (lib) mkOption types;
  inherit (reaperLib) reaperPreference reaperBitfield;
  cfg = config.programs.reaper.preferences.plugIns.compatibility;
in {
  options.programs.reaper.preferences.plugIns.compatibility = {
    preZeroOutputBuffers = reaBool "Pre-zero plug-in output buffers.";
    reduceDenormalization = reaBool "Reduce denormalization from plug-ins.";
    automationRateMs = mkOption {
      type = types.nullOr (types.addCheck types.number (n: n >= 0));
      default = null;
      description = "Automation interpolation interval in milliseconds (0 for once per buffer block).";
    };
    disableSavingFullPluginState = reaBool "Disable saving full plug-in state (may prevent exact project recall).";
  };

  config.programs.reaper.ini.contributions =
    reaperPreference.contributions [
      {
        path = "preferences.plugIns.compatibility.reduceDenormalization";
        gui = "Reduce denormalization from plug-ins";
        value = cfg.reduceDenormalization;
        section = "reaper";
        key = "fxdenorm";
        codec = "bool";
      }
      {
        path = "preferences.plugIns.compatibility.automationRateMs";
        gui = "Automation interpolation interval in milliseconds (0 for once per buffer block)";
        value = cfg.automationRateMs;
        section = "reaper";
        key = "fxenvinterp";
        codec = "float";
      }
    ]
    ++ map (entry: entry // {section = "reaper";}) (reaperBitfield.contributions {
      vstfullstate = [
        {
          optionPath = "preferences.plugIns.compatibility.preZeroOutputBuffers";
          gui = "Pre-zero plug-in output buffers";
          option = cfg.preZeroOutputBuffers;
          bit = 4;
        }
        {
          optionPath = "preferences.plugIns.compatibility.disableSavingFullPluginState";
          gui = "Disable saving full plug-in state (may prevent exact project recall)";
          option = cfg.disableSavingFullPluginState;
          bit = 1;
          inverted = true;
        }
      ];
    });
}
