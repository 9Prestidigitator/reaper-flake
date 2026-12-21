{
  config,
  lib,
  reaBool,
  reaEnum,
  reaperLib,
  ...
}: let
  inherit (lib) literalExpression mkOption types;
  inherit (reaperLib) reaperBitfield reaperPreference;
  inherit (reaperLib.reaperAppearance.rulerGrid) linePosition regionsAndMarkers;
  cfg = config.programs.reaper.preferences.appearance.rulerGrid;
  prefix = "preferences.appearance.rulerGrid";

  shading = ruler: unit: {
    enable = reaBool "Use the theme's odd and even track colors to divide the arrange view vertically when the ruler displays ${ruler}.";
    shadeEvery = mkOption {
      type = types.nullOr (types.ints.between 0 4095);
      default = null;
      example = 4;
      description = "Shading interval in ${unit}. Use 0 for zoom-dependent shading.";
    };
  };

  reaperBitfieldContributions = reaperBitfield.contributions {
    rulerlayout = [
      {
        optionPath = "${prefix}.showInArrangeView.regionsAndMarkers";
        gui = "Show regions and markers in arrange view";
        option = cfg.showInArrangeView.regionsAndMarkers;
        mask = 1048608;
        importValues = regionsAndMarkers;
      }
      {
        optionPath = "${prefix}.showInArrangeView.timeSignatureChanges";
        gui = "Show time signature changes in the arrange view";
        option = cfg.showInArrangeView.timeSignatureChanges;
        bit = 64;
        inverted = true;
      }
      {
        optionPath = "${prefix}.allowResizingRulerSmallEnoughToHideAllMarkersOrRegions";
        gui = "Allow resizing the ruler small enough to hide all markers or regions";
        option = cfg.allowResizingRulerSmallEnoughToHideAllMarkersOrRegions;
        bit = 16384;
      }
      {
        optionPath = "${prefix}.resizeRulerWhenLaneCountChanges";
        gui = "Resize the ruler when the lane count changes";
        option = cfg.resizeRulerWhenLaneCountChanges;
        bit = 65536;
        inverted = true;
      }
      {
        optionPath = "${prefix}.collapseRulerLanesWhenRulerIsTooSmallToDisplayThem";
        gui = "Collapse ruler lanes when the ruler is too small to display them";
        option = cfg.collapseRulerLanesWhenRulerIsTooSmallToDisplayThem;
        bit = 32768;
      }
      {
        optionPath = "${prefix}.hideRegionNumberIfRegionIsNamed";
        gui = "Hide the region number if the region is named";
        option = cfg.hideRegionNumberIfRegionIsNamed;
        bit = 256;
      }
      {
        optionPath = "${prefix}.hideMarkerNumberIfMarkerIsNamed";
        gui = "Hide the marker number if the marker is named";
        option = cfg.hideMarkerNumberIfMarkerIsNamed;
        bit = 131072;
      }
      {
        optionPath = "${prefix}.displayRegionNumberNameWhenRegionEdgeIsNotVisible";
        gui = "Display the region number and name when the region edge is not visible";
        option = cfg.displayRegionNumberNameWhenRegionEdgeIsNotVisible;
        bit = 512;
        inverted = true;
      }
      {
        optionPath = "${prefix}.displayRegionsWithSquareEdges";
        gui = "Display regions with square edges";
        option = cfg.displayRegionsWithSquareEdges;
        bit = 262144;
        inverted = true;
      }
      {
        optionPath = "${prefix}.displayMarkersWithSquareEdges";
        gui = "Display markers with square edges";
        option = cfg.displayMarkersWithSquareEdges;
        bit = 524288;
      }
    ];

    vgrid = [
      {
        optionPath = "${prefix}.divideArrangeViewVerticallyWhenRulerDisplaysTimeFramesOrSamples.enable";
        gui = "Divide arrange view vertically in seconds";
        option = cfg.divideArrangeViewVerticallyWhenRulerDisplaysTimeFramesOrSamples.enable;
        bit = 8192;
      }
      {
        optionPath = "${prefix}.divideArrangeViewVerticallyWhenRulerDisplaysTimeFramesOrSamples.shadeEvery";
        gui = "Shade every N seconds";
        option = cfg.divideArrangeViewVerticallyWhenRulerDisplaysTimeFramesOrSamples.shadeEvery;
        mask = 4095 * 65536;
        valueFor = seconds: seconds * 65536;
      }
      {
        optionPath = "${prefix}.divideArrangeViewVerticallyWhenRulerDisplaysBeats.enable";
        gui = "Divide arrange view vertically in measures";
        option = cfg.divideArrangeViewVerticallyWhenRulerDisplaysBeats.enable;
        bit = 4096;
      }
      {
        optionPath = "${prefix}.divideArrangeViewVerticallyWhenRulerDisplaysBeats.shadeEvery";
        gui = "Shade every N measures";
        option = cfg.divideArrangeViewVerticallyWhenRulerDisplaysBeats.shadeEvery;
        mask = 4095;
      }
      {
        optionPath = "${prefix}.resetGridLabelsAndShadingAtTheStartOfEachRegion";
        gui = "Reset grid labels and shading at the start of each region";
        option = cfg.resetGridLabelsAndShadingAtTheStartOfEachRegion;
        bit = 16384;
      }
    ];
  };
in {
  options.programs.reaper.preferences.appearance.rulerGrid = {
    rulerLabelSpacing = mkOption {
      type = types.nullOr (types.ints.between 0 100);
      default = null;
      example = 50;
      description = "Spacing between ruler labels, from 0 (closest) to 100 (widest). Reset selects 50.";
    };
    gridLines = reaEnum {
      enum = linePosition;
      coerce = "values";
      example = literalExpression "reaperAppearance.rulerGrid.linePosition.throughItems";
      description = "Where to draw grid lines relative to media items.";
    };
    markerLines = reaEnum {
      enum = linePosition;
      coerce = "values";
      example = literalExpression "reaperAppearance.rulerGrid.linePosition.overItems";
      description = "Where to draw marker lines relative to media items.";
    };
    dottedGridLines = reaBool "Draw dotted grid lines.";
    showInArrangeView = {
      regionsAndMarkers = reaEnum {
        enum = regionsAndMarkers;
        coerce = "values";
        example = literalExpression "reaperAppearance.rulerGrid.regionsAndMarkers.both";
        description = "Show both regions and markers, regions only, markers only, or neither in the arrange view.";
      };
      timeSignatureChanges = reaBool "Show time signature changes in the arrange view.";
    };
    divideArrangeViewVerticallyWhenRulerDisplaysTimeFramesOrSamples = shading "time, frames, or samples" "seconds";
    divideArrangeViewVerticallyWhenRulerDisplaysBeats = shading "beats" "measures";
    resetGridLabelsAndShadingAtTheStartOfEachRegion = reaBool "Reset grid labels and shading at the start of each region.";
    allowResizingRulerSmallEnoughToHideAllMarkersOrRegions = reaBool "Allow resizing the ruler small enough to hide all markers or regions.";
    resizeRulerWhenLaneCountChanges = reaBool "Resize the ruler when the lane count changes.";
    collapseRulerLanesWhenRulerIsTooSmallToDisplayThem = reaBool "Collapse ruler lanes when the ruler is too small to display them.";
    hideRegionNumberIfRegionIsNamed = reaBool "Hide the region number if the region is named.";
    hideMarkerNumberIfMarkerIsNamed = reaBool "Hide the marker number if the marker is named.";
    displayRegionNumberNameWhenRegionEdgeIsNotVisible = reaBool "Display the region number and name when the region edge is not visible.";
    displayRegionsWithSquareEdges = reaBool "Display regions with square edges.";
    displayMarkersWithSquareEdges = reaBool "Display markers with square edges.";
  };

  config.programs.reaper.ini.contributions =
    reaperPreference.contributions [
      {
        path = "${prefix}.rulerLabelSpacing";
        value = cfg.rulerLabelSpacing;
        section = "reaper";
        key = "rulerlabelspacing";
        codec = "integer";
      }
      {
        path = "${prefix}.gridLines";
        value = cfg.gridLines;
        section = "reaper";
        key = "gridinbg";
        codec = "integer";
      }
      {
        path = "${prefix}.markerLines";
        value = cfg.markerLines;
        section = "reaper";
        key = "gridinbg2";
        codec = "integer";
      }
      {
        path = "${prefix}.dottedGridLines";
        value = cfg.dottedGridLines;
        section = "reaper";
        key = "griddot";
        codec = "bool";
      }
    ]
    ++ map (entry: entry // {section = "reaper";}) reaperBitfieldContributions;
}
