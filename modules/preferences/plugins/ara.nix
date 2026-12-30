{
  config,
  reaBool,
  reaperLib,
  ...
}: let
  inherit (reaperLib) reaperBitfield;
  cfg = config.programs.reaper.preferences.plugIns.ara;
in {
  options.programs.reaper.preferences.plugIns.ara = {
    enable = reaBool "Enable ARA for supported plug-ins after restarting REAPER.";
    poolEdits = reaBool "Pool ARA edits for copies of the same source media by default.";
  };

  config.programs.reaper.ini.contributions = map (entry: entry // {section = "reaper";}) (reaperBitfield.contributions {
    ara = [
      {
        optionPath = "preferences.plugIns.ara.enable";
        gui = "Enable ARA for supported plug-ins after restarting REAPER";
        option = cfg.enable;
        bit = 1;
        inverted = true;
      }
      {
        optionPath = "preferences.plugIns.ara.poolEdits";
        gui = "Pool ARA edits for copies of the same source media by default";
        option = cfg.poolEdits;
        bit = 2;
        inverted = true;
      }
    ];
  });
}
