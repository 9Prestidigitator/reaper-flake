{
  config,
  lib,
  ...
}: let
  inherit (lib) mkOption types;
  cfg = config.programs.reaper.preferences.plugIns.extensions;
in {
  options.programs.reaper.preferences.plugIns.extensions.enabled = mkOption {
    type = types.attrsOf types.bool;
    default = {};
    example = {"reaper_imgui-x86_64.so" = true;};
    description = ''
      Whether REAPER loads each extension, keyed by the filename shown on
      the Extensions page. Changes take effect on restart. Unlisted files
      retain their settings. Install extensions separately with
      `programs.reaper.extensions`.
    '';
  };

  config.programs.reaper = {
    schema.sources."reaper-extensions.ini" = {
      format = "ini";
      adapter = "ini";
      adapters = ["reaper-extensions"];
    };

    ini.files."reaper-extensions.ini".reaper_extensions_disable = lib.mapAttrs (_: enabled:
      if enabled
      then 0
      else 1)
    cfg.enabled;
  };
}
