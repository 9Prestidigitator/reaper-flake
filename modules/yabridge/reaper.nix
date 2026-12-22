{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.programs.reaper;
  plugins = cfg.preferences.plugIns;
  alias = key: lib.mkAliasOptionModule (["programs" "reaper" "yabridge"] ++ lib.splitString "." key) (["programs" "yabridge"] ++ lib.splitString "." key);
in {
  imports = map alias ["enable" "variant" "pullRequests" "extraPatches" "package" "ctlPackage" "wine.install" "wine.package" "wine.prefix" "wine.initialize" "wine.winetricks" "prefixes" "pluginPaths" "managePluginPathsExclusively" "runner.enable" "runner.autoSync" "runner.winetricks.enable" "runner.desktop.enable" "sync.enable" "sync.force" "sync.prune" "settings" "settingsOrder"];
  config = lib.mkIf (pkgs.stdenv.hostPlatform.system == "x86_64-linux" && cfg.enable && config.programs.yabridge.enable) {
    programs.reaper.preferences.plugIns = {
      vst.searchPaths = lib.mkIf (!plugins.vst.enableUserPaths) ["~/.vst/yabridge" "~/.vst3/yabridge"];
      clap.searchPaths = lib.mkIf (!plugins.clap.enableUserPaths) ["~/.clap/yabridge"];
    };
  };
}
