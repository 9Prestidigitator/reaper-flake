{
  lib,
  pkgs,
  runCommand,
}: let
  reaperLib = import ../modules/lib {inherit lib;};
  evaluateMacos = settings:
    (lib.evalModules {
      specialArgs =
        reaperLib
        // {
          inherit reaperLib;
          pkgs = pkgs // {stdenv = pkgs.stdenv // {hostPlatform = pkgs.stdenv.hostPlatform // {isDarwin = true;};};};
        };
      modules = [
        ../modules/ini.nix
        ../modules/preferences/general
        {
          options.assertions = lib.mkOption {
            type = lib.types.listOf lib.types.unspecified;
            default = [];
          };
          options.programs.reaper.configPath = lib.mkOption {
            type = lib.types.str;
            default = "/tmp/reaper-macos-check";
          };
          config.programs.reaper.preferences.general.advancedUiSystemTweaks = settings;
        }
      ];
    }).config.programs.reaper.ini;
  macosSettings = enabled: {
    autoHideDockWhenFullscreen = enabled;
    roundedMacosButtons = enabled;
    useLargerListViewMarginsOnBigSur = enabled;
    mainWindowFullscreenButtonUsesReaperNativeFullscreen = enabled;
    allowRetinaDrawing = enabled;
    throttleMouseEvents = {
      wheel = enabled;
      swipe = enabled;
      move = enabled;
    };
    allowMacosDarkMode = enabled;
  };
  macosCases = lib.imap0 (i: scale: let
    values =
      (macosSettings (i != 0))
      // {
        dialogWindowScaling = scale;
        displayUpdates = builtins.elemAt ["automatic" "disableOptimizedDrawing" "forceClassicDrawing" "automatic"] i;
        modalWindowPositioning = i;
      };
    evaluated = evaluateMacos values;
  in {
    inherit values;
    payload = evaluated.generatedPayloadFiles."reaper.ini";
  }) ["small" "default" "larger" "extraLarge"];
  macosUnset = evaluateMacos {};
  macosPartial = evaluateMacos {allowRetinaDrawing = false;};

  evaluate = useAliases:
    lib.evalModules {
      specialArgs = reaperLib // {inherit pkgs reaperLib;};
      modules = [
        ../modules/ini.nix
        ../modules/windows.nix
        ../modules/preferences/general
        ../modules/preferences/project
        ../modules/preferences/audio
        ../modules/line-files.nix
        ../modules/preferences/appearance
        ../modules/preferences/editing-behavior
        ../modules/preferences/control-osc-web.nix
        {
          options.assertions = lib.mkOption {
            type = lib.types.listOf lib.types.unspecified;
            default = [];
          };
          options.warnings = lib.mkOption {
            type = lib.types.listOf lib.types.str;
            default = [];
          };
          options.programs.reaper.configPath = lib.mkOption {
            type = lib.types.str;
            default = "/tmp/reaper-preference-schema-tests";
          };

          config.programs.reaper.preferences = {
            appearance = {
              mediaItemButtons = {
                displayButtons.itemProperties = "resampledOrPhaseInverted";
                volumeControls = "both";
                itemVolumeHandle = "center";
              };
              fadesCrossfades = {
                showFadeInOutHandle = "belowWidth";
                showFadeCurveHandle = false;
                fadeInOutHandleMaximumWidth = 16;
              };
              peaksWaveforms = {
                sampleView = "dotsAndSinc";
                displayMidiCcLanesInArrangeView = "combined";
                tintMediaItemWaveformPeaks.trackColor = false;
                tintMediaItemBackground.trackColor = true;
              };
              trackMeters = {
                meterMinimumValue = -54;
                meterMaximumValue = -10;
                displayPreFaderLevels = true;
                makeObviousThatTrackInputIsClickable = false;
              };
              zoomScrollOffset.limitHorizontalZoomScrollToProjectStart = true;
              zoomScrollOffset.disableMousewheelVerticalZoomForTracksThatArePinnedInArrangeView = false;
              envelopeColors = [
                {
                  match = "Volume OR Pan";
                  color = "#20A0FF";
                }
                {
                  match = "John's";
                  color = "#00CC00";
                }
                {
                  match = ''A "name"'';
                  color = "#00000A";
                }
                {
                  match = "Wet";
                  color = "#ffaa00";
                  enable = false;
                }
              ];
              rulerGrid = {
                rulerLabelSpacing = 75;
                gridLines =
                  if useAliases
                  then "underItems"
                  else 2;
                markerLines =
                  if useAliases
                  then "throughItems"
                  else 1;
                dottedGridLines = false;
                showInArrangeView = {
                  regionsAndMarkers =
                    if useAliases
                    then "markersOnly"
                    else 1048608;
                  timeSignatureChanges = false;
                };
                divideArrangeViewVerticallyWhenRulerDisplaysTimeFramesOrSamples = {
                  enable = true;
                  shadeEvery = 10;
                };
                divideArrangeViewVerticallyWhenRulerDisplaysBeats = {
                  enable = false;
                  shadeEvery = 4;
                };
                resetGridLabelsAndShadingAtTheStartOfEachRegion = true;
              };
              tooltips = {
                uiElements = true;
                itemsEnvelopes = false;
                envsOnHover = false;
                peakAndLoudnessValueWhenMouseIsOverMediaItems = true;
                delay = 250;
              };
              trackControlPanels = {
                folderCollapseButtonCyclesTrackHeights =
                  if useAliases
                  then "normalHidden"
                  else 768;
                fixedLaneCollapseButtonChangesDisplay =
                  if useAliases
                  then "oneManyLanes"
                  else 1024;
              };
              zoomScrollOffset.verticalScrollStep.unit =
                if useAliases
                then "arrangeViewHeight"
                else 1;
              fasterTextRendering = true;
              drawVerticalTextBottomUp = true;
              framelessFloatingToolbarWindows = true;
              dontScaleToolbarButtonsBelow1to1 = false;
              dontScaleToolbarButtonsAbove1to1 = false;
              dontAnimateArmedActionToolbarButtons = true;
              dontAnimateAnyToolbarButtons = false;
              verticalSpaceAtBottomOfTrackNumber = 7;
              visualTrackSpacerSize = 24;
              limitTcpSpacerHeightToLaneSize = true;
              antialiasedFadesAndEnvelopes = false;
              horizontalGridLinesInAutomationLanes = true;
              filledAutomationEnvelopes = true;
              filledEnvelopesWhenDrawnOverMedia = false;
              envelopePointSizeScaling = 1.5;
              scaleNonSelectedPoint = 0.5;
              hightlightEditCursorOverLastSelectedTrack = false;
              showGuideLinesWhenEditing = true;
              solidEdgeOnTimeSelectionHighlight = true;
              solidEdgeOnLoopSelection = false;
              displayVerticalLineAtMousePosition = {
                enable = true;
                snap = "ignoreSnapIfControlKeyHeld";
              };
              playCursorWidth = 4;
              hideDockerTabsWhenSingleWindowAndSmallerThanPixels = 300;
              zoomScrollOffset.verticalScrollStep.trackHeight = 0.25;
            };
            audio = {
              closeAudioDeviceWhenStoppedAndApplicationIsInactive = true;
              closeAudioDeviceWhenInactiveAndTracksAreRecordArmed = false;
              closeAudioDeviceWhenInactiveAndReWireDevicesAreOpened = true;
              closeAudioDeviceWhenStoppedAndActive = true;
              warnWhenUnableToOpenAudioDevices = false;
              warnWhenUnableToOpenMidiDevices = true;
              warnWhenEnabledMidiDevicesAreNotPresent = false;
              autoBypassFxOnRecordArmAffectedTracksWhosePdcExceeds = {
                enable = true;
                ms = 5.5;
              };
              onlyBypassWhileActuallyRecording = false;
              temporarilyBypassOversamplingOnRecordArmAffectedTrack = true;
              autoBypassFxEvenWhenFxConfigurationOpen = true;
              stopProcessingAudioWhileWarningOfFailedDiskWrites = true;
              virtualLoopbackAudioHardwareChannel = 4;
              channelNamingMapping = {
                inputChannelNameAliasingRemapping.enable = true;
                outputChannelNameAliasingRemapping.enable = false;
                showNonStandardStereoChannelPairs = false;
                defaultMetronomeOutput = 3;
              };
            };
            controlOscWeb = {
              closeControlSurfaceDevicesWhenStoppedAndNotActiveApplication = false;
              closeControlSurfaceDevicesWhenRendering = true;
            };
            general = {
              recentProjectList.display =
                if useAliases
                then "fullPath"
                else reaperLib.reaperGeneral.recentProjectListDisplay.fullPath;
              startupSettings.skipAnimation = true;
              preventOsScreensaverWhenAudioActiveOrRendering = true;
              advancedUiSystemTweaks = {
                allowSnapGridRoutingWindowsToStayOpen = true;
                cpuAffinity.cpuIndexes = [0 2 4];
              };
              paths.doNotCopyOrMoveMediaFromTheFollowingPaths = ["/samples/a" "/samples/b"];
            };
            editingBehavior = {
              moveEditCursorOn = {
                timeSelectionChange = true;
                razorEditChange = false;
                pastingInsertingMedia = true;
                clickingFixedLaneCompArea = true;
              };
              moveEditCursorToEndOfRecordedItemsOnRecordStop = false;
              linkLoopPointsToTimeSelection = false;
              clearLoopPointsOnClickInRuler = true;
              clearTimeSelectionWhenEditCursorMovesOnClickInArrangeView = false;
              minimumTimeSelectionLoopRazorEditLength = 15;
              transientDetection = {
                settings = {
                  sensitivity = 0.425;
                  threshold = -18.5;
                  useZeroCrossing = false;
                  displayThresholdInMediaItemsWhileThisWindowIsOpen = true;
                  mediaItemSelectionFollowsTabToTransition = false;
                  moveByAtLeast1PixelWhenNavigatingByTransient = true;
                };
                tabThroughMidiNotes = true;
                treatMediaItemEdgesAsTransient = true;
              };
              clearExistingMediaItemEnvelopeSelectionWhenCreatingRazorEditArea = true;
              allowDualTrimOnlyIfBothItemsAreSelected = true;
              crossfadesStayTogetherDuringFadeEditsWhenTrimContentBehindMediaItemsIsEnabled = false;
              automaticallyDeleteEmptyTracksCreatedByDraggingItemsBelowTheLastTrackAndBack = true;
              draggingTheSourceStartOffsetOfTheActiveTakeAdjustsTheOffsetForAllTakes = false;
              ifNoItemsAreSelectedSomeSplitTrimDeleteActionsAffectAllItemsAtTheEditCursor = true;
              stretchingRazorEditAreaAddsStretchMarkersToAudioItems = false;
              normalizeActionsAffectAllTakesWithinAMediaItem = false;
              automaticallyZoomToTimeSelectionWhenRunningSampleEditActions = true;
              automaticallySelectRegionsMarkersWhenNavigatingViaActionOrJumpToTimeDialog = true;
              takeMarkerRankingLevels =
                if useAliases
                then reaperLib.reaperEditingBehavior.takeMarkerRankingLevels.threeUpOneDown
                else "threeUpOneDown";
              upDownCycleActionsSkipNoRanking = true;

              midiEditor = {
                flashMidiEditorKeysOnTrackInput = true;
                horizontalGridLinesInCcLanes = false;
                eventsPerQuarterNoteWhenDrawingCcLanes = {
                  value = 64;
                  zoomDependent = true;
                };
                defaultShapeForCcSegment = {
                  shape =
                    if useAliases
                    then reaperLib.reaperEditingBehavior.segmentShape.bezier
                    else "bezier";
                  reduceCcEventsWhenDrawing = false;
                };
                displayEmptySpaceAtTopBottomOfCcLanes = false;
                preventMouseEditsOfSingleCcEventsFromMovingPastOtherEvents = true;
                oneMidiEditorPer =
                  if useAliases
                  then reaperLib.reaperEditingBehavior.midiEditorPer.track
                  else "track";
                behaviorForOpenItemsInBuiltInMidiEditor =
                  if useAliases
                  then reaperLib.reaperEditingBehavior.openItemsInBuiltInMidiEditor.openAllMidiInTheProject
                  else "openAllMidiInTheProject";
                whenUsingOneMidiEditorPerProject = {
                  activeMidiItemFollowsSelectionChangesInArrangeView = {
                    enable = true;
                    type =
                      if useAliases
                      then reaperLib.reaperEditingBehavior.arrangeSelection.track
                      else "track";
                  };
                  selectionIsLinkedToVisibility = true;
                  selectionIsLinkedToEditability = false;
                  closeEditorWhenTheActiveItemIsDeletedInTheArrangeView = false;
                };
                makeAllMidiItemsEditableByDefaultIfTheyAreVisibleInTheEditor = true;
                avoid = {
                  settingItemsOnOtherTracksEditable = false;
                  settingItemsOnNonPlayingLanesVisible = true;
                };
                doubleClickOutsideTheBoundsOfAnyMediaItemToExtendTheNearestMedia = true;
                opacityOfInactiveSecondaryItem = 0.5;
                editableSecondaryItems = 0.25;
                defaultNoteColorMap = "/colors/midi.png";
              };
            };
            project = {
              defaultProjectTemplate = "/templates/default.RPP";
              itemFadeDefaults = {
                defaultFadeInFadeOutLength = 0.05;
                defaultCrossfadeLength = 0.08;
                defaultFadeInFadeOutShape = "exponential";
                defaultCrossfadeShape = "centerDip";
                importedMediaItems.fadeInFadeOut = true;
                recordedMediaItems = {
                  fadeInFadeOut = false;
                  overlap = "respectToolbarAutoCrossfadeButton";
                };
                splitMediaItems = {
                  fadeInFadeOut = true;
                  overlap = "overlapAndCrossfade";
                  overlapCrossfadePosition = "center";
                };
                fixedLaneCompAreas = false;
                trimContentBehindMediaEditsEnabled = "noCrossfade";
                trimContentBehindRazorEditsEnabled = "respectToolbarAutoCrossfadeButton";
                limitSplitCreatedFadeCrossfadeTo = {
                  enable = true;
                  pixels = 75;
                };
                rightClickOnCrossfadeSetsFadeShapeForOnlyOneSideOfTheCrossfade = true;
                applyFadeInFadeOutCrossfadePreferencesToMidiItems = true;
                defaultStretchMarkerFadeSizeForNewItem = 3.75;
              };
              itemLoopDefaults = {
                loopSourceFor = {
                  midiItems = true;
                  importedItems = true;
                  recordedItems = false;
                  gluedItems = false;
                };
                timeSelectionAutoPunchAudioRecordingCreatesLoopableSelection = true;
              };
              backups = {
                whenSaving.preservePreviouslySavedVersionsOfProjectAsProjectTimestampRppBak = {
                  enable = true;
                  limitBackupsToMostRecent = {
                    enable = true;
                    count = 7;
                  };
                  saveTimestampedBackupsToBackupsProjectSubdirectory = true;
                };
                autoSave = {
                  autoSaveInterval.mode = "anyTime";
                  autoSaveInterval.minutes = 10;
                  autoSaveToTimestampedFileInAdditionalDirectory.enable = true;
                  autoSaveToTimestampedFileInAdditionalDirectory.limitBackupsToMostRecent.enable = true;
                  autoSaveToTimestampedFileInProjectDirectory.enable = true;
                  autoSaveToTimestampedFileInProjectDirectory.limitAutoSavedBackupsToMostRecent.enable = true;
                  autoSaveToTimestampedFileInProjectDirectory.saveAutoSavedProjectBackupsToAutoSavesProjectSubdirectory = true;
                  autoSaveToTimestampedFileInAdditionalDirectory.limitBackupsToMostRecent.count = 4;
                  autoSaveToTimestampedFileInProjectDirectory.limitAutoSavedBackupsToMostRecent.count = 9;
                };
              };
            };
          };
        }
      ];
    };

  mixedCase = mask:
    (lib.evalModules {
      specialArgs = reaperLib // {inherit pkgs reaperLib;};
      modules = [
        ../modules/ini.nix
        {
          options.assertions = lib.mkOption {type = lib.types.listOf lib.types.unspecified;};
          config.programs.reaper.ini.contributions = [
            {
              kind = "bitfield";
              section = "REAPER";
              key = "Flags";
              mask = 1;
              value = 1;
              optionPath = "test.first";
            }
            {
              kind = "bitfield";
              section = "reaper";
              key = "flags";
              inherit mask;
              value = mask;
              optionPath = "test.second";
            }
          ];
        }
      ];
    }).config;
  evaluated = evaluate false;
  aliasIni = (evaluate true).config.programs.reaper.ini;
  ini = evaluated.config.programs.reaper.ini;
  sections = ini.sections.reaper;
  bitfields = ini.bitfields.reaper;
in
  assert lib.any (entry: !entry.assertion && lib.hasInfix "bitfield conflict" entry.message) (mixedCase 1).assertions;
  assert (mixedCase 2).programs.reaper.ini.bitfields.reaper.flags
  == {
    mask = 3;
    value = 3;
  };
  assert aliasIni.sections == ini.sections;
  assert aliasIni.bitfields == ini.bitfields;
  assert sections.splashanim == 0;
  assert sections.autoclosetrackwnds == 0;
  assert sections.cpuallowed == 21;
  assert evaluated.config.programs.reaper.lineFiles.files."reaper-env-colors.ini"
  == [
    ''COLOR 1 "Volume OR Pan" 20a0ff''
    "COLOR 1 John's 00cc00"
    "COLOR 1 'A \"name\"' 00000a"
    "COLOR 0 Wet ffaa00"
  ];
  assert sections.itemvolmode == 1;
  assert sections.itemfadehandle_maxwidth == 16;
  assert sections.sampleedges == 33;
  assert sections.vuminvol == -54;
  assert sections.vumaxvol == -10;
  assert bitfields.itemicons
  == {
    mask = 2103296 + 1064960 + 98304 + 16777216;
    value = 2097152 + 1064960 + 32768 + 16777216;
  };
  assert bitfields.peaksedges
  == {
    mask = 96;
    value = 64;
  };
  assert bitfields.tinttcp
  == {
    mask = 12;
    value = 12;
  };
  assert bitfields.nometers
  == {
    mask = 1028;
    value = 1028;
  };
  assert bitfields.vscrollflag
  == {
    mask = 7;
    value = 3;
  };
  assert sections.rulerlabelspacing == 75;
  assert sections.gridinbg == 2;
  assert sections.gridinbg2 == 1;
  assert sections.griddot == 0;
  assert bitfields.vgrid
  == {
    mask = 268402687;
    value = 679940;
  };
  assert sections.vscrollstep == 0.25;
  assert sections.nocopyfrompaths == ["/samples/a" "/samples/b"];
  assert sections.newprojtmpl == "/templates/default.RPP";
  assert sections.deffadelen == 0.05;
  assert sections.defsplitxfadelen == 0.08;
  assert sections.deffadeshape == 2;
  assert sections.defxfadeshape == 2;
  assert sections.splitmaxpix == 75;
  assert sections.stretchmarkerfade == 3.75;
  assert sections.savebackuplimit == 7;
  assert sections.autosavebackuplimit == 9;
  assert sections.autosavebackuplimit2 == 4;
  assert sections.autosavemode == 2;
  assert sections.autosaveint == 10;
  assert sections.tooltipdelay == 250;
  assert sections.trackitemgap == 7;
  assert sections.trackgapmax == 24;
  assert sections.env_pt_scale == 1.5;
  assert sections.env_pt_scale2 == 0.5;
  assert sections.playcursormode == 4;
  assert sections.dock_mini_tab_size == 300;
  assert sections.audioclosestop == 1;
  assert sections.pdcautobypassms == 5.5;
  assert sections.loopback_size == 4;
  assert sections.allstereopairs == 0;
  assert sections.metronome_defout == 3;
  assert sections.midiccdensity == -64;
  assert sections.mididefcolormap == "/colors/midi.png";
  assert sections.locklooptotime == 0;
  assert sections.minlooppx == 15;
  assert sections.transientsensitivity == 0.425;
  assert sections.transientthreshold == -18.5;
  assert bitfields.audiocloseinactive_linux
  == {
    mask =
      if pkgs.stdenv.hostPlatform.isLinux
      then 159
      else 128;
    value =
      if pkgs.stdenv.hostPlatform.isLinux
      then 149
      else 128;
  };
  assert pkgs.stdenv.hostPlatform.isLinux
  || bitfields.audiocloseinactive
  == {
    mask = 31;
    value = 21;
  };
  assert bitfields.tooltips
  == {
    mask = 15;
    value = 13;
  };
  assert bitfields.textflags
  == {
    mask = 1;
    value = 1;
  };
  assert if pkgs.stdenv.hostPlatform.isLinux
  then
    bitfields.nativedrawtext_linux
    == {
      mask = 1;
      value = 0;
    }
  else !(bitfields ? nativedrawtext_linux);
  assert bitfields.custommenu
  == {
    mask = 1812;
    value = 784;
  };
  assert bitfields.tcpalign
  == {
    mask = 9984;
    value = 1792;
  };
  assert bitfields.envlanes
  == {
    mask = 120;
    value = 24;
  };
  assert bitfields.guidelines2
  == {
    mask = 252;
    value = 184;
  };
  assert bitfields.timeseledge
  == {
    mask = 3;
    value = 1;
  };
  assert bitfields.errnowarn
  == {
    mask = 4131;
    value = 4129;
  };
  assert bitfields.optimizesilence
  == {
    mask = 116;
    value = 52;
  };
  assert bitfields.useinnc
  == {
    mask = 3;
    value = 1;
  };
  assert bitfields.saveopts.mask == 12989;
  assert bitfields.saveopts.value == 12989;
  assert bitfields.loopnewitems
  == {
    mask = 62;
    value = 50;
  };
  assert bitfields.midivu
  == {
    mask = 267387276;
    value = 75497868;
  };
  assert bitfields.midiccenv
  == {
    mask = 55;
    value = 37;
  };
  assert bitfields.midieditor
  == {
    mask = 30647;
    value = 29478;
  };
  assert bitfields.itemclickmovecurs
  == {
    mask = 1785;
    value = 1185;
  };
  assert bitfields.tabtotransflag
  == {
    mask = 63;
    value = 53;
  };
  assert bitfields.areasel
  == {
    mask = 5;
    value = 4;
  };
  assert bitfields.relativeedges
  == {
    mask = 278944;
    value = 262432;
  };
  assert bitfields.rulerlayout
  == {
    mask = 1048674;
    value = 1048674;
  };
  assert bitfields.itemranks
  == {
    mask = 287;
    value = 19;
  };
  assert bitfields.splitautoxfade
  == {
    mask = 524287;
    value = 387475;
  };
  assert macosUnset.sections == {} && macosUnset.bitfields == {};
  assert macosPartial.bitfields.reaper.osxdisplayoptions
  == {
    mask = 2;
    value = 2;
  };
    runCommand "reaper-preference-schema-tests" {
      nativeBuildInputs = [pkgs.python3];
      MACOS_SCHEMA = macosUnset.generatedSchemaFile;
      MACOS_CASES = pkgs.writeText "macos-preferences-cases.json" (builtins.toJSON macosCases);
      MACOS_WRITER = ../scripts/write_config.py;
      MACOS_IMPORTER = ../scripts/reaper2nix.py;
    } ''
      python3 ${./test_schema.py}
      touch "$out"
    ''
