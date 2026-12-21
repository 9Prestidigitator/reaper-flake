{
  config,
  lib,
  ...
}: let
  inherit (lib) mkOption types;
  cfg = config.programs.reaper.preferences.appearance.envelopeColors;
  file = "reaper-env-colors.ini";

  # REAPER uses the first available delimiter and does not escape quotes.
  delimiters = [''"'' "'" "`"];
  delimiter = text: lib.findFirst (char: !(lib.hasInfix char text)) null delimiters;
  quote = text: let
    char = delimiter text;
  in
    if builtins.match "[^[:space:]\"'`][^[:space:]]*" text != null
    then text
    else char + text + char;

  render = rule: let
    enabled =
      if rule.enable
      then "1"
      else "0";
    rgb = lib.toLower (builtins.substring 1 6 rule.color);
  in "COLOR ${enabled} ${quote rule.match} ${rgb}";
in {
  options.programs.reaper.preferences.appearance.envelopeColors = mkOption {
    default = [];
    description = ''
      Ordered envelope color overrides. Each rule matches an envelope name
      using REAPER's filter syntax. Existing unmanaged rules are retained.
    '';
    example = [
      {
        match = "Volume OR Pan";
        color = "#20a0ff";
      }
    ];
    type = types.listOf (types.submodule {
      options = {
        match = mkOption {
          type =
            types.addCheck types.singleLineStr (text:
              text != "" && !(lib.hasInfix "\r" text) && delimiter text != null);
          description = "Envelope name filter. Leave at least one quote delimiter available.";
        };
        color = mkOption {
          type = types.strMatching "#[0-9a-fA-F]{6}";
          description = "Envelope color in #RRGGBB format.";
        };
        enable = mkOption {
          type = types.bool;
          default = true;
          description = "Enable this envelope color override.";
        };
      };
    });
  };

  config.programs.reaper = {
    schema.sources.${file} = {
      format = "line";
      adapter = "reaper-env-colors";
    };
    lineFiles.files.${file} = map render cfg;
  };
}
