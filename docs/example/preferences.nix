{
  reaperAppearance,
  reaperGeneral,
  reaperMouse,
  ...
}: {
  programs.reaper.preferences = {
    general = {
      startupSettings = {
        openProjectOnStartup = reaperGeneral.openProjectOnStartup.prompt;

        # REAPER itself is updated by Nix.
        automaticallyCheckForNewVersions = false;
        createNewProjectTabWhenOpeningMedia = true;
        showSplashScreenOnStartup = false;
        skipAnimation = true;
        checkForMultipleInstancesWhenLaunching = true;
        checkForMultipleInstancesWhenLaunchingWithProjectMedia = true;
      };

      recentProjectList = {
        maximumProjects = 50;
        displayProjectTitle = true;
        display = reaperGeneral.recentProjectListDisplay.fileNameAndFullPath;
        addLoadedProjects = true;
        addSaveCopyProjects = true;
        removeOldProjectWhenSavingNewVersion = true;
      };

      preventOsScreensaverWhenAudioActiveOrRendering = true;

      filenameAutoIncrement = {
        suffix = "_001";
        ensureAutoIncrementedFilenamesHaveHigherNumberThanSimilarNamedFiles = true;
        treatUnderscoreAndDashAsInterchangeable = true;
      };

      advancedUiSystemTweaks = {
        # macOS controls; INI settings have no effect on other platforms.
        autoHideDockWhenFullscreen = true;
        roundedMacosButtons = true;
        useLargerListViewMarginsOnBigSur = true;
        dialogWindowScaling = reaperGeneral.dialogWindowScaling.larger;
        mainWindowFullscreenButtonUsesReaperNativeFullscreen = true;
        allowRetinaDrawing = true;
        displayUpdates = reaperGeneral.displayUpdates.automatic;
        throttleMouseEvents = {
          wheel = true;
          swipe = true;
          move = false;
        };
        # Darwin only: configures both app preference domains; requires relaunch.
        allowMacosDarkMode = true;

        uiScale = 1.0;
        fontSizeAdjustment = 1.0;
        allowSnapGridRoutingWindowsToStayOpen = true;
        allowKeyboardCommandsEvenWhenMouseEditing = false;
        modalWindowPositioning = reaperGeneral.modalWindowPositioning.lastWindowPosition;
        useLargeNonToolWindowFrames = false;
      };

      undo = {
        maximumUndoMemory = 512;
        includeSelection = {
          item = true;
          time = true;
          cursorPosition = false;
          track = false;
          envelopePoint = false;
          midiEvents = false;
        };
        keepNewestStateWhenApproachingMemoryLimit = true;
        storeMultipleRedoPathsWhenPossible = true;

        # Embedded undo histories can make projects and autosaves very large.
        saveHistoryWithProjectFiles = false;
        allowLoadingHistory = false;
        showLastUndoPointInMenuBar = true;
      };

      paths = {
        # Choose a real location for your own setup.
        defaultProjectSavePath = "~/REAPER Projects";
        defaultRenderPath = "Renders";

        # Peak files are disposable waveform caches. Keep them out of project,
        # media, and sample-library directories.
        peakCache = {
          storeAllInAlternatePath = true;
          alternatePath = "~/.cache/reaper-peaks";
        };
      };

      keyboardMultitouch = {
        useAlternateKeyboardSectionWhenRecording = true;
        commitChangesToEditFieldsAfterOneSecond = true;
        preventAltKeyFocusingMainMenu = true;
        allowSpaceKeyForNavigationInWindows = true;
        sendSpaceKeyFromPluginTextFieldsToMainWindow = false;
      };
    };

    project = {
      # Establish a project directory before recording or importing media.
      promptToSaveOnNewProject = true;
      openPropertiesOnNewProject = false;

      projectLoading = {
        lookForProjectMediaInProjectDirectoryBeforeQualifiedPath = true;
        promptWhenFilesAreNotFound = true;
        showLoadStatusAndSplash = true;
      };

      projectSaving = {
        saveFileReferencesWithRelativePathnames = true;
        defaultSaveAsWildcardPattern = "$project";
        saveNewVersionSuffix = "_001";
      };

      backups = {
        whenSaving = {
          preservePreviouslySavedVersionOfProjectAsProjectRppBak = false;
          preserveAllPreviouslySavedVersionsOfProjectInOneLargeProjectRppBak = false;
          preservePreviouslySavedVersionsOfProjectAsProjectTimestampRppBak = {
            enable = true;
            saveTimestampedBackupsToBackupsProjectSubdirectory = true;
            limitBackupsToMostRecent = {
              enable = true;
              count = 50;
              unit = "copies";
            };
          };
        };

        autoSave = {
          autoSaveToTimestampedFileInProjectDirectory = {
            enable = true;
            saveAutoSavedProjectBackupsToAutoSavesProjectSubdirectory = true;
            limitAutoSavedBackupsToMostRecent = {
              enable = true;
              count = 50;
              unit = "copies";
            };
          };
          autoSaveToProjectFile = false;
          autoSaveUnsavedProjectsToTemporaryFile = true;
          autoSaveInterval = {
            minutes = 5;
            mode = "whenNotRecording";
          };
        };
      };

      trackSendDefaults = {
        # Kenny Gioia uses -6 dB as the example for useful starting headroom.
        trackVolumeFaderGain = -6.0;
        mainParentSend = true;
        visibleEnvelopes = {
          preFxVolume = false;
          preFxPan = false;
          volume = false;
          pan = false;
          mute = false;
        };
        envelopePointShape = "linear";
        automationMode = "trimRead";
        armNewEnvelopes = false;
        newVolumeEnvelopes = {
          scaling = "volumeFader";
          warnWhenChangingScalingChangesEnvelopeSound = true;
        };
        trackHeightInNewProjects = "medium";
        showInMixer = true;
        fixedItemLanes = true;

        fixedLaneDefaults = {
          laneSize = "bigLanes";
          showPlayOnlyOneLane = false;
          hideLaneButtons = false;
          createCompAreasForNewRecordingWhileComping = true;
          newRecordingBehavior = "newRecordingAddsLanesNewLanesPlayExclusively";
          automaticallyDeleteEmptyLanesAtBottomOfTrack = true;
          allowEditingSourceMediaWhileComping = false;
          mediaItemsInHigherNumberedLanesMaskPlaybackOfLowerNumberedLanes = false;
        };

        trackMeterDisplay = {
          display = "stereoPeaks";
          displayGainReductionForPlugInsThatSupportIt = true;
          lufsMeasuresFirstTwoChannelsOnlyIgnoreSidechain = true;
        };

        recordArm = false;
        recordConfig = {
          monitorInput = "monitorInput";
          record = "recordInputAudioOrMidi";
          input = -1;
          automaticRecordArmWhenTrackSelected = false;
          monitorTrackMediaWhenRecording = false;
          preservePdcDelayedMonitoringInRecordedItems = false;
        };

        sendsTrackHardwareOutputs = {
          sendGain = 0.0;
          hardwareOutputGain = 0.0;
          sendHardwareOutputMode = "postFaderPostPan";
          sendsSendMidiByDefault = true;
          sendsSendAudioByDefault = true;
        };
      };

      itemFadeDefaults = {
        defaultFadeInFadeOutLength = 0.01;
        defaultCrossfadeLength = 0.01;
        defaultFadeInFadeOutShape = "logarithmic";
        defaultCrossfadeShape = "equalGain";

        # Preserve transients in imported samples, but protect edits and newly
        # recorded audio against clicks.
        importedMediaItems.fadeInFadeOut = false;
        recordedMediaItems = {
          fadeInFadeOut = true;
          overlap = "respectToolbarAutoCrossfadeButton";
        };
        splitMediaItems = {
          fadeInFadeOut = true;
          overlap = "respectToolbarAutoCrossfadeButton";
          overlapCrossfadePosition = "center";
        };
        fixedLaneCompAreas = true;
        trimContentBehindMediaEditsEnabled = "respectToolbarAutoCrossfadeButton";
        trimContentBehindRazorEditsEnabled = "respectToolbarAutoCrossfadeButton";
        limitSplitCreatedFadeCrossfadeTo = {
          enable = true;
          pixels = 50;
        };
        applyFadeInFadeOutCrossfadePreferencesToMidiItems = false;
        defaultStretchMarkerFadeSizeForNewItem = 2.5;
      };

      # Audio recordings and one-shot samples should not unexpectedly repeat;
      # MIDI and deliberately glued items remain convenient to extend as loops.
      itemLoopDefaults = {
        loopSourceFor = {
          importedItems = false;
          midiItems = true;
          recordedItems = false;
          gluedItems = true;
        };
        timeSelectionAutoPunchAudioRecordingCreatesLoopableSelection = false;
      };
    };

    audio = {
      closeAudioDeviceWhenStoppedAndApplicationIsInactive = false;
      closeAudioDeviceWhenInactiveAndTracksAreRecordArmed = false;
      closeAudioDeviceWhenStoppedAndActive = false;
      warnWhenUnableToOpenAudioDevices = true;
      warnWhenUnableToOpenMidiDevices = true;
      warnWhenEnabledMidiDevicesAreNotPresent = true;

      # Keep record-armed monitoring responsive in projects with latent or
      # oversampled mixing FX. Raise the threshold if the transitions are too
      # aggressive for a particular workflow.
      autoBypassFxOnRecordArmAffectedTracksWhosePdcExceeds = {
        enable = true;
        ms = 5.0;
      };
      onlyBypassWhileActuallyRecording = false;
      temporarilyBypassOversamplingOnRecordArmAffectedTrack = true;
      autoBypassFxEvenWhenFxConfigurationOpen = false;
      stopProcessingAudioWhileWarningOfFailedDiskWrites = true;
    };

    appearance = {
      mediaItems = {
        displayMediaItemTakeName = true;
        displayMediaItemPitchPlayrateIfSet = true;
        displayMediaItemGainIfSet = true;
        drawLabelsOverSolidBackgroundForEasierReading = false;
        showLabelsForItemsWhenItemEdgesAreNotVisible = true;
        drawLabelsAboveTheItemWhenMediaItemHeightIsMoreThan = {
          enable = true;
          pixels = 28;
        };
        hideLabelsWhenMediaItemHeightIsLessThan = 28; # Pixels.
        itemTakeRatePitch = "normalLabels";
        automaticallyColorAnyRecordingPassThatAddsTakesOrLanes = true;
        automaticallyColorAnyMediaItemsThatSharePooledMidiEvents = true;
        fasterLessPreciseItemBackgroundDisplayRequiresThemeReload = true;
        drawSelectionIndicatorOnItems = true;
        maximumStretchMarkerHandleSize = {
          pixels = 6;
          percentOfTakeHeight = 12;
        };
      };

      tooltips = {
        uiElements = true;
        itemsEnvelopes = true;
        envsOnHover = true;
        peakAndLoudnessValueWhenMouseIsOverMediaItems = true;
        delay = 250;
      };
      fasterTextRendering = true;
      antialiasedFadesAndEnvelopes = true;
      horizontalGridLinesInAutomationLanes = true;
      filledAutomationEnvelopes = true;
      filledEnvelopesWhenDrawnOverMedia = false;
      envelopePointSizeScaling = 1.25;
      scaleNonSelectedPoint = 0.8;
      hightlightEditCursorOverLastSelectedTrack = true;
      showGuideLinesWhenEditing = true;
      solidEdgeOnTimeSelectionHighlight = true;
      solidEdgeOnLoopSelection = true;
      displayVerticalLineAtMousePosition = {
        enable = true;
        snap = "respectToolbarSnapButton";
      };
      playCursorWidth = 2;
      hideDockerTabsWhenSingleWindowAndSmallerThanPixels = 300;

      trackControlPanels = {
        setTrackLabelBackgroundToCustomTrackColors = true;
        tintTrackPanelBackgrounds = false;
        alignTcpControlsWhenTrackIconsOrFixedItemLanesAreUsed = true;
        showFxInserts = true;
        showSends = true;
        groupSendsWithFxInserts = false;
        groupFxParametersWithInserts = true;
        allowReorderingEmptySlotsInTcpMcpFxLists = true;
        trackGroupingIndicators = reaperAppearance.trackControlPanels.trackGroupingIndicators.ribbons;
        folderCollapseButtonCyclesTrackHeights =
          reaperAppearance.trackControlPanels.folderCollapseButtonCyclesTrackHeights.normalSmallCollapsed;
        fixedLaneCollapseButtonChangesDisplay =
          reaperAppearance.trackControlPanels.fixedLaneCollapseButtonChangesDisplay.bigSmallLanes;
        volumeFaderRange = {
          minimum = -72;
          maximum = 12;
        };
        volumeFaderShape = reaperAppearance.trackControlPanels.volumeFaderShape.maxPrecisionAt0Db;
      };

      mediaItemButtons = {
        displayButtons.locked = true;
        displayButtons.notLocked = true;
        displayButtons.muted = true;
        displayButtons.notMuted = false;
        displayButtons.perTakeFx = true;
        displayButtons.noFx = false;
        displayButtons.automationEnvelopes = true;
        displayButtons.noActiveEnvelopes = true;
        displayButtons.notes = true;
        displayButtons.noNotes = true;
        displayButtons.itemProperties = "resampledOrPhaseInverted";
        displayButtons.grouped = true;
        displayButtons.pooledMidiAra = true;
        displayButtons.itemTimebase = "whenOverridden";
        volumeControls = "both";
        hideButtonsWhenTakeHeightIsLessThan = 32;
        itemVolumeHandle = "center";
      };

      fadesCrossfades = {
        preventEditingFadeInOut.minimumWidth = 32;
        preventEditingFadeInOut.minimumHeight = 12;
        allowMouseToTarget.fadeInOutCurve = true;
        allowMouseToTarget.fadeStartEndLine = false;
        allowMouseToTarget.sCurveForAllFadeShapes = true;
        showFadeInOutHandle = "belowWidth";
        fadeInOutHandleMaximumWidth = 16;
        showCrossfadeHandle = "always";
        showFadeCurveHandle = true;
        showSCurveHandleForAllFadeShapes = true;
        hideFadeCurveHandles.minimumWidth = 48;
        hideFadeCurveHandles.minimumHeight = 40;
        useCrossfadeEditorThemeColors = true;
        applyColorsToCrossfadedAreaOnly = true;
      };

      trackMeters = {
        meterUpdateFrequency = 60;
        meterDecay = 90;
        meterMinimumValue = -54;
        meterMaximumValue = 12;
        scaleGainReductionFromPluginsBy = 3;
        showTrackInputWhenRecArmed = true;
        makeObviousThatTrackInputIsClickable = false;
        showMidiVelocityOnTrackMeter = true;
        showMidiOutputActivityOnTrackMeter = false;
        stickyClipIndicators = false;
        resetMeterPeakIndicatorsOnPlaySeek = true;
        displayPreFaderLevels = true;
      };

      peaksWaveforms = {
        displayPeaks = true;
        displayWhileRecording = false;
        minimumHeight = 12;
        onlyDisplayPeaksForSelectedTracks = true;
        onlyDisplayPeaksForSoloedOrUnmutedTracksAndItems = true;
        sampleView = "dotsAndSinc";
        highlightSampleEditsEvenWhenZoomedOut = true;
        drawWaveformZeroLinesAbovePeaks = true;
        fillWaveformsToZeroLine = true;
        scalePeaksByPreFxVolumePanAndPerTakeEnvelopes = false;
        drawFaintPeaksInFolderTracks = false;
        drawFaintPeaksInAutomationEnvelopeLanes = false;
        displayMidiCcLanesInArrangeView = "combined";
        displayMidi.programNames = false;
        displayMidi.textEvents = true;
        highResolutionSpectrogram.enable = true;
        highResolutionSpectrogram.maximumArrangeViewWidth = 30;
        highResolutionSpectrogram.minimumItemHeight = 35;
        antialiasedPeakAndWaveformDrawing = false;
        drawEdges.peaks = true;
        drawEdges.waveforms = false;
        drawEdges.midiEvents = true;
        tintMediaItemWaveformPeaks.trackColor = true;
        tintMediaItemWaveformPeaks.itemColor = false;
        tintMediaItemWaveformPeaks.takeColor = true;
        tintMediaItemBackground.trackColor = false;
        tintMediaItemBackground.itemColor = true;
        tintMediaItemBackground.takeColor = false;
        tintStrength.selected = 3;
        tintStrength.unselected = 1;
      };

      envelopeColors = [
        {
          match = "Volume OR Pan";
          color = "#20a0ff";
        }
        {
          match = "Wet";
          color = "#ffaa00";
          enable = false;
        }
      ];

      rulerGrid = {
        rulerLabelSpacing = 75;
        gridLines = reaperAppearance.rulerGrid.linePosition.underItems;
        dottedGridLines = false;
        markerLines = reaperAppearance.rulerGrid.linePosition.throughItems;
        showInArrangeView = {
          regionsAndMarkers = reaperAppearance.rulerGrid.regionsAndMarkers.markersOnly;
          timeSignatureChanges = false;
        };
        divideArrangeViewVerticallyWhenRulerDisplaysTimeFramesOrSamples = {
          enable = true;
          shadeEvery = 10;
        };
        divideArrangeViewVerticallyWhenRulerDisplaysBeats = {
          enable = true;
          shadeEvery = 4;
        };
        resetGridLabelsAndShadingAtTheStartOfEachRegion = true;
        allowResizingRulerSmallEnoughToHideAllMarkersOrRegions = true;
        resizeRulerWhenLaneCountChanges = false;
        collapseRulerLanesWhenRulerIsTooSmallToDisplayThem = true;
        hideRegionNumberIfRegionIsNamed = true;
        hideMarkerNumberIfMarkerIsNamed = true;
        displayRegionNumberNameWhenRegionEdgeIsNotVisible = false;
        displayRegionsWithSquareEdges = false;
        displayMarkersWithSquareEdges = true;
      };

      zoomScrollOffset = {
        verticalZoomCenter = reaperAppearance.zoomScrollOffset.zoomCenter.vertical.lastSelectedTrack;
        maximumVerticalZoom = 1.0;
        envelopeLaneVerticalZoom = 0.5;
        horizontalZoomCenter = reaperAppearance.zoomScrollOffset.zoomCenter.horizontal.mouseCursor;
        limitHorizontalZoomScrollToProjectStart = true;
        disableMousewheelVerticalZoomForTracksThatArePinnedInArrangeView = true;
        verticalScrollStep = {
          unit = reaperAppearance.zoomScrollOffset.verticalScrollStep.units.trackHeight;
          trackHeight = 0.5;
          arrangeViewHeight = 0.1;
        };
        overlappingMediaItems = {
          offset = 100;
          drawAsOpaque = false;
          arrangeInCreationOrder = false;
        };
      };
    };

    editingBehavior = {
      moveEditCursorOn = {
        timeSelectionChange = true;
        razorEditChange = true;
        pastingInsertingMedia = true;
        clickingFixedLaneCompArea = true;
      };
      moveEditCursorToEndOfRecordedItemsOnRecordStop = false;
      linkLoopPointsToTimeSelection = true;
      clearLoopPointsOnClickInRuler = false;
      clearTimeSelectionWhenEditCursorMovesOnClickInArrangeView = false;
      minimumTimeSelectionLoopRazorEditLength = 5;

      midiEditor = {
        flashMidiEditorKeysOnTrackInput = true;
        horizontalGridLinesInCcLanes = true;
        eventsPerQuarterNoteWhenDrawingCcLanes = {
          value = 32;
          zoomDependent = true;
        };
        defaultShapeForCcSegment = {
          shape = "linear";
          reduceCcEventsWhenDrawing = true;
        };
        displayEmptySpaceAtTopBottomOfCcLanes = true;
        preventMouseEditsOfSingleCcEventsFromMovingPastOtherEvents = true;
        oneMidiEditorPer = "project";
        behaviorForOpenItemsInBuiltInMidiEditor = "openAllMidiInTheProject";
        whenUsingOneMidiEditorPerProject = {
          activeMidiItemFollowsSelectionChangesInArrangeView = {
            enable = true;
            type = "mediaItem";
          };
          selectionIsLinkedToVisibility = false;
          selectionIsLinkedToEditability = true;
          closeEditorWhenTheActiveItemIsDeletedInTheArrangeView = false;
        };
        makeAllMidiItemsEditableByDefaultIfTheyAreVisibleInTheEditor = false;
        avoid = {
          settingItemsOnOtherTracksEditable = true;
          settingItemsOnNonPlayingLanesVisible = true;
        };
        doubleClickOutsideTheBoundsOfAnyMediaItemToExtendTheNearestMedia = true;
        opacityOfInactiveSecondaryItem = 0.25;
        editableSecondaryItems = 0.75;
      };

      # Middle-drag hand scrolling and single-click MIDI-note insertion
      mouseModifiers = {
        importedContexts = with reaperMouse; [
          contexts.arrange.middleDrag
          contexts.midiPianoRoll.leftClick
        ];
        contexts = with reaperMouse;
          merge [
            (set contexts.arrange.middleDrag modifiers.none (mouse 7))
            (set contexts.midiPianoRoll.leftClick modifiers.none (mouse 4))
          ];
      };
    };

    media = {
      setMediaItemsOfflineWhenApplicationIsNotActive = false;
      allowVideosToGoOfflineSlow = false;
      promptToConfirmFilenameOnOpenCopyInEditor = true;
      duplicateTakeFxWhenSplittingItemsIncludingSplitsCausedByRecordingNewTakes = false;
      # Whole milliseconds, as displayed on Preferences > Media.
      tailLengthWhenUsingApplyFxToItems = 1000;
      takeFxTailLength = 2000;
    };

    plugIns = {
      automaticallyResizeFxWindow.up = true;
      compatibility.reduceDenormalization = true;
      vst = {
        scanOnStartup = true;
        knobMode = "relative";
        parameterAutomationNotifications = "ignoreWhenClosed";
      };
      lv2.appendMidi = true;
      clap.enableNixPaths = true;
      ara.poolEdits = true;
      reascript = {
        python.enable = true;
        clearConsoleBeforeRunning = true;
        ideWatchIntervalMs = 500;
      };
      # Match the installed filename on the Extensions page.
      # extensions.enabled."reaper_imgui-x86_64.so" = true;
      reaimgui.dockWithShift = true;
    };
  };
}
