{
  config,
  lib,
  reaBool,
  reaEnum,
  reaperLib,
  ...
}: let
  inherit (lib) types;
  inherit (reaperLib) reaperBitfield reaperPreference;
  cfg = config.programs.reaper.preferences.appearance.fadesCrossfades;
  prefix = "preferences.appearance.fadesCrossfades";

  showFadeInOutHandleValues = {
    always = 65536;
    never = 0;
    belowWidth = 32768;
  };

  showCrossfadeHandleValues = {
    always = 131072;
    whenNotVerticallyAligned = 0;
  };

  reaperBitfieldContributions = reaperBitfield.contributions {
    relativeedges = [
      {
        optionPath = "${prefix}.allowMouseToTarget.fadeInOutCurve";
        gui = "Allow the mouse to target the fade-in or fade-out curve";
        option = cfg.allowMouseToTarget.fadeInOutCurve;
        bit = 1024;
        inverted = true;
      }
      {
        optionPath = "${prefix}.allowMouseToTarget.fadeStartEndLine";
        gui = "Allow the mouse to target the fade start or end line";
        option = cfg.allowMouseToTarget.fadeStartEndLine;
        bit = 2048;
        inverted = true;
      }
      {
        optionPath = "${prefix}.allowMouseToTarget.sCurveForAllFadeShapes";
        gui = "Target the S-curve via the bottom half of any fade shape";
        option = cfg.allowMouseToTarget.sCurveForAllFadeShapes;
        bit = 131072;
      }
      {
        optionPath = "${prefix}.useCrossfadeEditorThemeColors";
        gui = "Use crossfade editor theme colors when editing crossfades with the mouse";
        option = cfg.useCrossfadeEditorThemeColors;
        bit = 4096;
      }
      {
        optionPath = "${prefix}.applyColorsToCrossfadedAreaOnly";
        gui = "Apply crossfade editor theme colors only to the crossfaded area in the arrange view";
        option = cfg.applyColorsToCrossfadedAreaOnly;
        bit = 32768;
      }
    ];
    itemicons = [
      {
        optionPath = "${prefix}.showFadeInOutHandle";
        gui = "When to show the fade-in or fade-out handle";
        option = cfg.showFadeInOutHandle;
        mask = 98304;
        valueFor = value: showFadeInOutHandleValues.${value};
        importValues = showFadeInOutHandleValues;
      }
      {
        optionPath = "${prefix}.showCrossfadeHandle";
        gui = "When to show the crossfade handle";
        option = cfg.showCrossfadeHandle;
        mask = 131072;
        valueFor = value: showCrossfadeHandleValues.${value};
        importValues = showCrossfadeHandleValues;
      }
      {
        optionPath = "${prefix}.showFadeCurveHandle";
        gui = "Show the fade curve handle";
        option = cfg.showFadeCurveHandle;
        bit = 16777216;
        inverted = true;
      }
      {
        optionPath = "${prefix}.showSCurveHandleForAllFadeShapes";
        gui = "Show the S-curve handle for all fade shapes";
        option = cfg.showSCurveHandleForAllFadeShapes;
        bit = 33554432;
      }
    ];
  };
in {
  options.programs.reaper.preferences.appearance.fadesCrossfades = {
    preventEditingFadeInOut.minimumWidth = reaperPreference.option {
      type = types.nullOr types.ints.unsigned;
      example = 32;
      description = "Minimum item width in pixels for editing fades.";
    };
    preventEditingFadeInOut.minimumHeight = reaperPreference.option {
      type = types.nullOr types.ints.unsigned;
      example = 12;
      description = "Minimum item height in pixels for editing fades.";
    };
    allowMouseToTarget.fadeInOutCurve = reaBool "Allow the mouse to target the fade-in or fade-out curve.";
    allowMouseToTarget.fadeStartEndLine = reaBool "Allow the mouse to target the fade start or end line.";
    allowMouseToTarget.sCurveForAllFadeShapes = reaBool "Target the S-curve via the bottom half of any fade shape.";
    showFadeInOutHandle = reaEnum {
      enum = showFadeInOutHandleValues;
      coerce = "names";
      example = "belowWidth";
      description = "When to show the fade-in or fade-out handle.";
    };
    fadeInOutHandleMaximumWidth = reaperPreference.option {
      type = types.nullOr types.ints.unsigned;
      example = 16;
      description = "Fade width threshold in pixels for the belowWidth setting.";
    };
    showCrossfadeHandle = reaEnum {
      enum = showCrossfadeHandleValues;
      coerce = "names";
      example = "always";
      description = "When to show the crossfade handle.";
    };
    showFadeCurveHandle = reaBool "Show the fade curve handle.";
    showSCurveHandleForAllFadeShapes = reaBool "Show the S-curve handle for all fade shapes.";
    hideFadeCurveHandles.minimumWidth = reaperPreference.option {
      type = types.nullOr types.ints.unsigned;
      example = 48;
      description = "Minimum fade width in pixels for showing curve handles.";
    };
    hideFadeCurveHandles.minimumHeight = reaperPreference.option {
      type = types.nullOr types.ints.unsigned;
      example = 40;
      description = "Minimum fade height in pixels for showing curve handles.";
    };
    useCrossfadeEditorThemeColors = reaBool "Use crossfade editor theme colors when editing crossfades with the mouse.";
    applyColorsToCrossfadedAreaOnly = reaBool "Apply crossfade editor theme colors only to the crossfaded area in the arrange view.";
  };

  config.programs.reaper.ini.contributions =
    reaperPreference.contributions [
      {
        path = "${prefix}.preventEditingFadeInOut.minimumWidth";
        value = cfg.preventEditingFadeInOut.minimumWidth;
        section = "reaper";
        key = "itemfade_minwidth";
        codec = "integer";
      }
      {
        path = "${prefix}.preventEditingFadeInOut.minimumHeight";
        value = cfg.preventEditingFadeInOut.minimumHeight;
        section = "reaper";
        key = "itemfade_minheight";
        codec = "integer";
      }
      {
        path = "${prefix}.fadeInOutHandleMaximumWidth";
        value = cfg.fadeInOutHandleMaximumWidth;
        section = "reaper";
        key = "itemfadehandle_maxwidth";
        codec = "integer";
      }
      {
        path = "${prefix}.hideFadeCurveHandles.minimumWidth";
        value = cfg.hideFadeCurveHandles.minimumWidth;
        section = "reaper";
        key = "itemfadecurve_minwidth";
        codec = "integer";
      }
      {
        path = "${prefix}.hideFadeCurveHandles.minimumHeight";
        value = cfg.hideFadeCurveHandles.minimumHeight;
        section = "reaper";
        key = "itemfadecurve_minheight";
        codec = "integer";
      }
    ]
    ++ map (entry: entry // {section = "reaper";}) reaperBitfieldContributions;
}
