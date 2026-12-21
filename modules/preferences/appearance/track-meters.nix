{
  config,
  lib,
  reaBool,
  reaperLib,
  ...
}: let
  inherit (lib) types;
  inherit (reaperLib) reaperBitfield reaperPreference;
  cfg = config.programs.reaper.preferences.appearance.trackMeters;
  prefix = "preferences.appearance.trackMeters";

  reaperBitfieldContributions = reaperBitfield.contributions {
    nometers = [
      {
        optionPath = "${prefix}.showTrackInputWhenRecArmed";
        gui = "Show the track input when the track is armed for recording";
        option = cfg.showTrackInputWhenRecArmed;
        bit = 2;
        inverted = true;
      }
      {
        optionPath = "${prefix}.makeObviousThatTrackInputIsClickable";
        gui = "Emphasize that the track input is clickable";
        option = cfg.makeObviousThatTrackInputIsClickable;
        bit = 4;
        inverted = true;
      }
      {
        optionPath = "${prefix}.displayPreFaderLevels";
        gui = "Display pre-fader levels on track meters";
        option = cfg.displayPreFaderLevels;
        bit = 1024;
      }
    ];
    midivu = [
      {
        optionPath = "${prefix}.showMidiVelocityOnTrackMeter";
        gui = "Show MIDI velocity on the track meter";
        option = cfg.showMidiVelocityOnTrackMeter;
        bit = 1;
        inverted = true;
      }
      {
        optionPath = "${prefix}.showMidiOutputActivityOnTrackMeter";
        gui = "Show MIDI output activity on the track meter";
        option = cfg.showMidiOutputActivityOnTrackMeter;
        bit = 2;
        inverted = true;
      }
    ];
  };
in {
  options.programs.reaper.preferences.appearance.trackMeters = {
    meterUpdateFrequency = reaperPreference.option {
      type = types.nullOr types.ints.positive;
      example = 60;
      description = "Meter update frequency in Hz.";
    };
    meterDecay = reaperPreference.option {
      type = types.nullOr types.ints.positive;
      example = 90;
      description = "Meter decay in dB per second.";
    };
    meterMinimumValue = reaperPreference.option {
      type = types.nullOr (types.addCheck types.int (n: n < 0));
      example = -54;
      description = "Minimum meter level in dB. Use a negative integer.";
    };
    meterMaximumValue = reaperPreference.option {
      type = types.nullOr types.int;
      example = 12;
      description = "Maximum meter level in dB.";
    };
    scaleGainReductionFromPluginsBy = reaperPreference.option {
      type = types.nullOr types.ints.positive;
      example = 3;
      description = "Meter dB per dB of plug-in gain reduction.";
    };
    showTrackInputWhenRecArmed = reaBool "Show the track input when the track is armed for recording.";
    makeObviousThatTrackInputIsClickable = reaBool "Emphasize that the track input is clickable.";
    showMidiVelocityOnTrackMeter = reaBool "Show MIDI velocity on the track meter.";
    showMidiOutputActivityOnTrackMeter = reaBool "Show MIDI output activity on the track meter.";
    stickyClipIndicators = reaBool "Keep clip indicators lit until reset.";
    resetMeterPeakIndicatorsOnPlaySeek = reaBool "Reset meter peak indicators on play or seek.";
    displayPreFaderLevels = reaBool "Display pre-fader levels on track meters.";
  };

  config.programs.reaper.ini.contributions =
    reaperPreference.contributions [
      {
        path = "${prefix}.meterUpdateFrequency";
        value = cfg.meterUpdateFrequency;
        section = "reaper";
        key = "vuupdfreq";
        codec = "integer";
      }
      {
        path = "${prefix}.meterDecay";
        value = cfg.meterDecay;
        section = "reaper";
        key = "vudecay";
        codec = "integer";
      }
      {
        path = "${prefix}.meterMinimumValue";
        value = cfg.meterMinimumValue;
        section = "reaper";
        key = "vuminvol";
        codec = "integer";
      }
      {
        path = "${prefix}.meterMaximumValue";
        value = cfg.meterMaximumValue;
        section = "reaper";
        key = "vumaxvol";
        codec = "integer";
      }
      {
        path = "${prefix}.scaleGainReductionFromPluginsBy";
        value = cfg.scaleGainReductionFromPluginsBy;
        section = "reaper";
        key = "grvuscale";
        codec = "integer";
      }
      {
        path = "${prefix}.stickyClipIndicators";
        value = cfg.stickyClipIndicators;
        section = "reaper";
        key = "vuclipstick";
        codec = "bool";
      }
      {
        path = "${prefix}.resetMeterPeakIndicatorsOnPlaySeek";
        value = cfg.resetMeterPeakIndicatorsOnPlaySeek;
        section = "reaper";
        key = "resetvuplay";
        codec = "bool";
      }
    ]
    ++ map (entry: entry // {section = "reaper";}) reaperBitfieldContributions;
}
