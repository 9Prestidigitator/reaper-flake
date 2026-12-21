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
  cfg = config.programs.reaper.preferences.appearance.peaksWaveforms;
  prefix = "preferences.appearance.peaksWaveforms";

  sampleViewValues = {
    dotsAndLines = 0;
    filledSamples = 2;
    outlinedSamples = 4;
    steppedSamples = 8;
    smooth = 16;
    sincSmoothed = 32;
    dotsAndSinc = 33;
  };

  displayMidiCcLanesInArrangeViewValues = {
    none = 96;
    firstVisible = 32;
    combined = 64;
    multipleWhenSpacePermits = 0;
  };

  reaperBitfieldContributions = reaperBitfield.contributions {
    showpeaks = [
      {
        optionPath = "${prefix}.displayPeaks";
        gui = "Display media item peaks";
        option = cfg.displayPeaks;
        bit = 1;
      }
      {
        optionPath = "${prefix}.displayWhileRecording";
        gui = "Display peaks while recording";
        option = cfg.displayWhileRecording;
        bit = 2;
      }
      {
        optionPath = "${prefix}.onlyDisplayPeaksForSelectedTracks";
        gui = "Only display peaks for selected tracks";
        option = cfg.onlyDisplayPeaksForSelectedTracks;
        bit = 4;
      }
      {
        optionPath = "${prefix}.onlyDisplayPeaksForSoloedOrUnmutedTracksAndItems";
        gui = "Only display peaks on tracks and items that are soloed or unmuted";
        option = cfg.onlyDisplayPeaksForSoloedOrUnmutedTracksAndItems;
        bit = 8;
      }
      {
        optionPath = "${prefix}.drawFaintPeaksInFolderTracks";
        gui = "Draw faint peaks in folder tracks";
        option = cfg.drawFaintPeaksInFolderTracks;
        bit = 16;
        inverted = true;
      }
      {
        optionPath = "${prefix}.highResolutionSpectrogram.enable";
        gui = "Display a high-resolution spectrogram when zoomed in using spectrogram view";
        option = cfg.highResolutionSpectrogram.enable;
        bit = 1048576;
      }
    ];
    peaksedges = [
      {
        optionPath = "${prefix}.highlightSampleEditsEvenWhenZoomedOut";
        gui = "Highlight sample edits even when zoomed out";
        option = cfg.highlightSampleEditsEvenWhenZoomedOut;
        bit = 256;
      }
      {
        optionPath = "${prefix}.drawWaveformZeroLinesAbovePeaks";
        gui = "Draw waveform zero lines above peaks and waveforms";
        option = cfg.drawWaveformZeroLinesAbovePeaks;
        bit = 128;
      }
      {
        optionPath = "${prefix}.fillWaveformsToZeroLine";
        gui = "Fill waveforms to the zero line";
        option = cfg.fillWaveformsToZeroLine;
        bit = 2048;
      }
      {
        optionPath = "${prefix}.scalePeaksByPreFxVolumePanAndPerTakeEnvelopes";
        gui = "Scale peaks by pre-FX volume, pan and per-take envelopes";
        option = cfg.scalePeaksByPreFxVolumePanAndPerTakeEnvelopes;
        bit = 512;
        inverted = true;
      }
      {
        optionPath = "${prefix}.displayMidiCcLanesInArrangeView";
        gui = "Show no CC data, the first lane visible in the MIDI editor, one combined lane or multiple lanes when space permits";
        option = cfg.displayMidiCcLanesInArrangeView;
        mask = 96;
        valueFor = value: displayMidiCcLanesInArrangeViewValues.${value};
        importValues = displayMidiCcLanesInArrangeViewValues;
      }
      {
        optionPath = "${prefix}.antialiasedPeakAndWaveformDrawing";
        gui = "Antialias peaks and waveforms when the theme permits";
        option = cfg.antialiasedPeakAndWaveformDrawing;
        bit = 1024;
        inverted = true;
      }
      {
        optionPath = "${prefix}.drawEdges.peaks";
        gui = "Draw edges on peaks when the theme permits";
        option = cfg.drawEdges.peaks;
        bit = 1;
      }
      {
        optionPath = "${prefix}.drawEdges.waveforms";
        gui = "Draw edges on waveforms when the theme permits";
        option = cfg.drawEdges.waveforms;
        bit = 2;
      }
      {
        optionPath = "${prefix}.drawEdges.midiEvents";
        gui = "Draw edges on MIDI events when the theme permits";
        option = cfg.drawEdges.midiEvents;
        bit = 4;
      }
    ];
    envlanes = [
      {
        optionPath = "${prefix}.drawFaintPeaksInAutomationEnvelopeLanes";
        gui = "Draw faint peaks in automation envelope lanes";
        option = cfg.drawFaintPeaksInAutomationEnvelopeLanes;
        bit = 4;
      }
    ];
    midipeaks = [
      {
        optionPath = "${prefix}.displayMidi.programNames";
        gui = "Display MIDI program names";
        option = cfg.displayMidi.programNames;
        bit = 1;
        inverted = true;
      }
      {
        optionPath = "${prefix}.displayMidi.textEvents";
        gui = "Display MIDI text events";
        option = cfg.displayMidi.textEvents;
        bit = 2;
      }
    ];
    tinttcp = [
      {
        optionPath = "${prefix}.tintMediaItemWaveformPeaks.trackColor";
        gui = "Tint waveform peaks with the track color when the theme permits";
        option = cfg.tintMediaItemWaveformPeaks.trackColor;
        bit = 4;
        inverted = true;
      }
      {
        optionPath = "${prefix}.tintMediaItemWaveformPeaks.itemColor";
        gui = "Tint waveform peaks with the item color when the theme permits";
        option = cfg.tintMediaItemWaveformPeaks.itemColor;
        bit = 16;
        inverted = true;
      }
      {
        optionPath = "${prefix}.tintMediaItemWaveformPeaks.takeColor";
        gui = "Tint waveform peaks with the take color when the theme permits";
        option = cfg.tintMediaItemWaveformPeaks.takeColor;
        bit = 128;
        inverted = true;
      }
      {
        optionPath = "${prefix}.tintMediaItemBackground.trackColor";
        gui = "Tint item backgrounds with the track color when the theme permits";
        option = cfg.tintMediaItemBackground.trackColor;
        bit = 8;
      }
      {
        optionPath = "${prefix}.tintMediaItemBackground.itemColor";
        gui = "Tint item backgrounds with the item color when the theme permits";
        option = cfg.tintMediaItemBackground.itemColor;
        bit = 32;
      }
      {
        optionPath = "${prefix}.tintMediaItemBackground.takeColor";
        gui = "Tint item backgrounds with the take color when the theme permits";
        option = cfg.tintMediaItemBackground.takeColor;
        bit = 256;
      }
    ];
  };
in {
  options.programs.reaper.preferences.appearance.peaksWaveforms = {
    displayPeaks = reaBool "Display media item peaks.";
    displayWhileRecording = reaBool "Display peaks while recording.";
    minimumHeight = reaperPreference.option {
      type = types.nullOr types.ints.unsigned;
      example = 12;
      description = "Minimum height in pixels for displaying peaks.";
    };
    onlyDisplayPeaksForSelectedTracks = reaBool "Only display peaks for selected tracks.";
    onlyDisplayPeaksForSoloedOrUnmutedTracksAndItems = reaBool "Only display peaks on tracks and items that are soloed or unmuted.";
    sampleView = reaEnum {
      enum = sampleViewValues;
      coerce = "names";
      example = "dotsAndSinc";
      description = "How to draw individual samples.";
    };
    highlightSampleEditsEvenWhenZoomedOut = reaBool "Highlight sample edits even when zoomed out.";
    drawWaveformZeroLinesAbovePeaks = reaBool "Draw waveform zero lines above peaks and waveforms.";
    fillWaveformsToZeroLine = reaBool "Fill waveforms to the zero line.";
    scalePeaksByPreFxVolumePanAndPerTakeEnvelopes = reaBool "Scale peaks by pre-FX volume, pan and per-take envelopes.";
    drawFaintPeaksInFolderTracks = reaBool "Draw faint peaks in folder tracks.";
    drawFaintPeaksInAutomationEnvelopeLanes = reaBool "Draw faint peaks in automation envelope lanes.";
    displayMidiCcLanesInArrangeView = reaEnum {
      enum = displayMidiCcLanesInArrangeViewValues;
      coerce = "names";
      example = "combined";
      description = "Show no CC data, the first lane visible in the MIDI editor, one combined lane or multiple lanes when space permits.";
    };
    displayMidi.programNames = reaBool "Display MIDI program names.";
    displayMidi.textEvents = reaBool "Display MIDI text events.";
    highResolutionSpectrogram.enable = reaBool "Display a high-resolution spectrogram when zoomed in using spectrogram view.";
    highResolutionSpectrogram.maximumArrangeViewWidth = reaperPreference.option {
      type = types.nullOr (types.ints.between 1 600);
      example = 30;
      description = "Maximum arrange view width in seconds for high-resolution spectrograms.";
    };
    highResolutionSpectrogram.minimumItemHeight = reaperPreference.option {
      type = types.nullOr (types.ints.between 1 100);
      example = 35;
      description = "Minimum item height as a percentage of the arrange view.";
    };
    antialiasedPeakAndWaveformDrawing = reaBool "Antialias peaks and waveforms when the theme permits.";
    drawEdges.peaks = reaBool "Draw edges on peaks when the theme permits.";
    drawEdges.waveforms = reaBool "Draw edges on waveforms when the theme permits.";
    drawEdges.midiEvents = reaBool "Draw edges on MIDI events when the theme permits.";
    tintMediaItemWaveformPeaks.trackColor = reaBool "Tint waveform peaks with the track color when the theme permits.";
    tintMediaItemWaveformPeaks.itemColor = reaBool "Tint waveform peaks with the item color when the theme permits.";
    tintMediaItemWaveformPeaks.takeColor = reaBool "Tint waveform peaks with the take color when the theme permits.";
    tintMediaItemBackground.trackColor = reaBool "Tint item backgrounds with the track color when the theme permits.";
    tintMediaItemBackground.itemColor = reaBool "Tint item backgrounds with the item color when the theme permits.";
    tintMediaItemBackground.takeColor = reaBool "Tint item backgrounds with the take color when the theme permits.";
    tintStrength.selected = reaperPreference.option {
      type = types.nullOr (types.ints.between 0 4);
      example = 3;
      description = "Selected item background tint strength when the theme permits.";
    };
    tintStrength.unselected = reaperPreference.option {
      type = types.nullOr (types.ints.between 0 4);
      example = 1;
      description = "Unselected item background tint strength when the theme permits.";
    };
  };

  config.programs.reaper.ini.contributions =
    reaperPreference.contributions [
      {
        path = "${prefix}.minimumHeight";
        value = cfg.minimumHeight;
        section = "reaper";
        key = "peaks_minheight";
        codec = "integer";
      }
      {
        path = "${prefix}.sampleView";
        value = cfg.sampleView;
        section = "reaper";
        key = "sampleedges";
        codec = reaperCodecs.enum sampleViewValues;
      }
      {
        path = "${prefix}.highResolutionSpectrogram.maximumArrangeViewWidth";
        value = cfg.highResolutionSpectrogram.maximumArrangeViewWidth;
        section = "reaper";
        key = "hiresspec_maxl";
        codec = "integer";
      }
      {
        path = "${prefix}.highResolutionSpectrogram.minimumItemHeight";
        value = cfg.highResolutionSpectrogram.minimumItemHeight;
        section = "reaper";
        key = "hiresspec_minh";
        codec = "integer";
      }
      {
        path = "${prefix}.tintStrength.selected";
        value = cfg.tintStrength.selected;
        section = "reaper";
        key = "selitem_tintalpha";
        codec = "integer";
      }
      {
        path = "${prefix}.tintStrength.unselected";
        value = cfg.tintStrength.unselected;
        section = "reaper";
        key = "unselitem_tintalpha";
        codec = "integer";
      }
    ]
    ++ map (entry: entry // {section = "reaper";}) reaperBitfieldContributions;
}
