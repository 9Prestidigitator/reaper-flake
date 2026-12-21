{
  arrangeSnap = {
    doNotSnapIndicatorLine = 0;
    respectToolbarSnapButton = 32;
    ignoreSnapIfShiftKeyHeld = 96;
    ignoreSnapIfControlKeyHeld = 160;
    ignoreSnapIfShiftOrControlKeyHeld = 224;
  };

  trackControlPanels = {
    trackGroupingIndicators = {
      ribbons = 0;
      linesOnEdge = 1;
      none = 2;
    };

    panFaderUnitDisplay = {
      percent100 = 0;
      percent90 = 1;
    };

    volumeFaderShape = {
      default = -1.0;
      linearDb = 1.0;
      reaperV3 = 2.3;
      maxPrecisionAt0Db = 4.0;
    };

    folderCollapseButtonCyclesTrackHeights = {
      normalSmallCollapsed = 0;
      normalSmallHidden = 256;
      normalCollapsed = 512;
      normalHidden = 768;
    };

    fixedLaneCollapseButtonChangesDisplay = {
      bigSmallLanes = 0;
      oneManyLanes = 1024;
    };
  };

  rulerGrid = {
    linePosition = {
      overItems = 0;
      throughItems = 1;
      underItems = 2;
    };

    # Bit 32 hides regions. Bit 1048576 gives markers the opposite visibility.
    regionsAndMarkers = {
      both = 0;
      neither = 32;
      regionsOnly = 1048576;
      markersOnly = 1048608;
    };
  };

  zoomScrollOffset = {
    zoomCenter = {
      horizontal = {
        editCursorOrPlayCursor = 0;
        editCursor = 1;
        centerOfView = 2;
        mouseCursor = 3;
      };
      vertical = {
        trackAtViewCenter = 0;
        topOfView = 1;
        lastSelectedTrack = 2;
        trackUnderMouse = 3;
      };
    };

    verticalScrollStep = {
      units = {
        trackHeight = 0;
        arrangeViewHeight = 1;
      };
    };
  };
}
