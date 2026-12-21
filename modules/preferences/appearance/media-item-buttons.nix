{
  config,
  lib,
  reaBool,
  reaEnum,
  reaperLib,
  ...
}: let
  inherit (lib) types;
  inherit (reaperLib) reaperBitfield reaperCodecs reaperPreference;
  cfg = config.programs.reaper.preferences.appearance.mediaItemButtons;
  prefix = "preferences.appearance.mediaItemButtons";

  itemPropertiesValues = {
    always = 2048;
    resampled = 0;
    phaseInverted = 2101248;
    resampledOrPhaseInverted = 2097152;
    never = 4096;
  };

  itemTimebaseValues = {
    never = 0;
    always = 4194304;
    whenOverridden = 8388608;
  };

  volumeControlsValues = {
    handle = 0;
    knob = 16384;
    both = 1064960;
    neither = 1048576;
  };

  itemVolumeHandleValues = {
    top = 0;
    center = 1;
  };

  reaperBitfieldContributions = reaperBitfield.contributions {
    itemicons = [
      {
        optionPath = "${prefix}.displayButtons.locked";
        gui = "Show the lock button on locked items";
        option = cfg.displayButtons.locked;
        bit = 1;
      }
      {
        optionPath = "${prefix}.displayButtons.notLocked";
        gui = "Show the lock button on unlocked items";
        option = cfg.displayButtons.notLocked;
        bit = 2;
      }
      {
        optionPath = "${prefix}.displayButtons.muted";
        gui = "Show the mute button on muted items";
        option = cfg.displayButtons.muted;
        bit = 16;
      }
      {
        optionPath = "${prefix}.displayButtons.notMuted";
        gui = "Show the mute button on unmuted items";
        option = cfg.displayButtons.notMuted;
        bit = 32;
      }
      {
        optionPath = "${prefix}.displayButtons.perTakeFx";
        gui = "Show the FX button for takes with effects";
        option = cfg.displayButtons.perTakeFx;
        bit = 4;
      }
      {
        optionPath = "${prefix}.displayButtons.noFx";
        gui = "Show the FX button for takes without effects";
        option = cfg.displayButtons.noFx;
        bit = 8;
      }
      {
        optionPath = "${prefix}.displayButtons.automationEnvelopes";
        gui = "Show the envelope button for active take envelopes";
        option = cfg.displayButtons.automationEnvelopes;
        bit = 262144;
        inverted = true;
      }
      {
        optionPath = "${prefix}.displayButtons.noActiveEnvelopes";
        gui = "Show the envelope button when no envelopes are active";
        option = cfg.displayButtons.noActiveEnvelopes;
        bit = 524288;
      }
      {
        optionPath = "${prefix}.displayButtons.notes";
        gui = "Show the notes button on items with notes";
        option = cfg.displayButtons.notes;
        bit = 64;
      }
      {
        optionPath = "${prefix}.displayButtons.noNotes";
        gui = "Show the notes button on items without notes";
        option = cfg.displayButtons.noNotes;
        bit = 128;
      }
      {
        optionPath = "${prefix}.displayButtons.itemProperties";
        gui = "When to display the item properties button";
        option = cfg.displayButtons.itemProperties;
        mask = 2103296;
        valueFor = value: itemPropertiesValues.${value};
        importValues = itemPropertiesValues;
      }
      {
        optionPath = "${prefix}.displayButtons.grouped";
        gui = "Show the grouping button for grouped items";
        option = cfg.displayButtons.grouped;
        bit = 256;
      }
      {
        optionPath = "${prefix}.displayButtons.pooledMidiAra";
        gui = "Show the pooled MIDI or ARA button";
        option = cfg.displayButtons.pooledMidiAra;
        bit = 8192;
        inverted = true;
      }
      {
        optionPath = "${prefix}.displayButtons.itemTimebase";
        gui = "Show the timebase button always, only for track or item overrides, or never";
        option = cfg.displayButtons.itemTimebase;
        mask = 12582912;
        valueFor = value: itemTimebaseValues.${value};
        importValues = itemTimebaseValues;
      }
      {
        optionPath = "${prefix}.volumeControls";
        gui = "Show the volume knob, item volume handle, both controls, or neither";
        option = cfg.volumeControls;
        mask = 1064960;
        valueFor = value: volumeControlsValues.${value};
        importValues = volumeControlsValues;
      }
    ];
  };
in {
  options.programs.reaper.preferences.appearance.mediaItemButtons = {
    displayButtons.locked = reaBool "Show the lock button on locked items.";
    displayButtons.notLocked = reaBool "Show the lock button on unlocked items.";
    displayButtons.muted = reaBool "Show the mute button on muted items.";
    displayButtons.notMuted = reaBool "Show the mute button on unmuted items.";
    displayButtons.perTakeFx = reaBool "Show the FX button for takes with effects.";
    displayButtons.noFx = reaBool "Show the FX button for takes without effects.";
    displayButtons.automationEnvelopes = reaBool "Show the envelope button for active take envelopes.";
    displayButtons.noActiveEnvelopes = reaBool "Show the envelope button when no envelopes are active.";
    displayButtons.notes = reaBool "Show the notes button on items with notes.";
    displayButtons.noNotes = reaBool "Show the notes button on items without notes.";
    displayButtons.itemProperties = reaEnum {
      enum = itemPropertiesValues;
      coerce = "names";
      example = "resampledOrPhaseInverted";
      description = "When to display the item properties button.";
    };
    displayButtons.grouped = reaBool "Show the grouping button for grouped items.";
    displayButtons.pooledMidiAra = reaBool "Show the pooled MIDI or ARA button.";
    displayButtons.itemTimebase = reaEnum {
      enum = itemTimebaseValues;
      coerce = "names";
      example = "whenOverridden";
      description = "Show the timebase button always, only for track or item overrides, or never.";
    };
    volumeControls = reaEnum {
      enum = volumeControlsValues;
      coerce = "names";
      example = "both";
      description = "Show the volume knob, item volume handle, both controls, or neither.";
    };
    hideButtonsWhenTakeHeightIsLessThan = reaperPreference.option {
      type = types.nullOr types.ints.unsigned;
      example = 32;
      description = "Hide buttons below this take height in pixels.";
    };
    itemVolumeHandle = reaEnum {
      enum = itemVolumeHandleValues;
      coerce = "names";
      example = "center";
      description = "Position of 0 dB when the item volume handle is visible.";
    };
  };

  config.programs.reaper.ini.contributions =
    reaperPreference.contributions [
      {
        path = "${prefix}.hideButtonsWhenTakeHeightIsLessThan";
        value = cfg.hideButtonsWhenTakeHeightIsLessThan;
        section = "reaper";
        key = "itemicons_minheight";
        codec = "integer";
      }
      {
        path = "${prefix}.itemVolumeHandle";
        value = cfg.itemVolumeHandle;
        section = "reaper";
        key = "itemvolmode";
        codec = reaperCodecs.enum itemVolumeHandleValues;
      }
    ]
    ++ map (entry: entry // {section = "reaper";}) reaperBitfieldContributions;
}
