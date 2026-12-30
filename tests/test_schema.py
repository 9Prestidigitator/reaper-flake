import json
import os
import configparser
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path


SCHEMA_PATH = os.environ.get("REAPER_SCHEMA_PATH")


@unittest.skipUnless(SCHEMA_PATH, "REAPER_SCHEMA_PATH is only set by the Nix check")
class StaticSchemaTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.schema = json.loads(Path(SCHEMA_PATH).read_text())

    def test_schema_declares_only_supported_sources(self):
        self.assertEqual(
            set(self.schema["sources"]),
            {
                "ReaPack/reaper-flake-state.json",
                "reaper.ini",
                "reapack.ini",
                "reaper-kb.ini",
                "reaper-env-colors.ini",
                "reaper-menu.ini",
                "reaper-mouse.ini",
                "reaper-extensions.ini",
            },
        )
        self.assertEqual(
            self.schema["sources"]["reaper-menu.ini"]["adapters"],
            ["reaper-menu"],
        )
        self.assertEqual(
            self.schema["sources"]["reaper-menu.ini"]["adapterConfig"][
                "toolbarTextIcons"
            ],
            {"normal": "text", "tooltip": "text_tt", "wide": "text_wide"},
        )
        self.assertEqual(
            self.schema["sources"]["reaper-mouse.ini"]["adapters"],
            ["reaper-mouse"],
        )
        self.assertEqual(
            self.schema["sources"]["reaper.ini"]["adapters"],
            ["reaper-layout"],
        )

    def test_backup_counts_have_independent_ini_keys(self):
        options = {option["path"]: option for option in self.schema["options"]}
        prefix = "preferences.project.backups"
        expected = {
            f"{prefix}.whenSaving.preservePreviouslySavedVersionsOfProjectAsProjectTimestampRppBak.limitBackupsToMostRecent.count": "savebackuplimit",
            f"{prefix}.autoSave.autoSaveToTimestampedFileInProjectDirectory.limitAutoSavedBackupsToMostRecent.count": "autosavebackuplimit",
            f"{prefix}.autoSave.autoSaveToTimestampedFileInAdditionalDirectory.limitBackupsToMostRecent.count": "autosavebackuplimit2",
        }
        for path, key in expected.items():
            with self.subTest(path=path):
                self.assertEqual(options[path]["key"], key)
                self.assertEqual(options[path]["codec"], "integer")

    def test_unset_options_remain_in_the_schema(self):
        paths = {option["path"] for option in self.schema["options"]}
        self.assertIn("preferences.general.undo.maximumUndoMemory", paths)
        self.assertIn("preferences.appearance.trackControlPanels.showFxInserts", paths)

    def test_plugin_search_paths_use_list_codecs(self):
        options = {option["path"]: option for option in self.schema["options"]}
        arch, platform = os.environ["REAPER_HOST_SYSTEM"].split("-", 1)
        mac = platform == "darwin"
        expected = {
            "preferences.plugIns.vst.searchPaths": (
                ("vstpath_arm64" if arch == "aarch64" else "vstpath64") if mac else "vstpath"
            ),
            "preferences.plugIns.lv2.searchPaths": "lv2path_mac" if mac else "lv2path_linux",
            "preferences.plugIns.clap.searchPaths": f"clap_path_{'macos' if mac else 'linux'}-{arch}",
        }

        for path, key in expected.items():
            with self.subTest(path=path):
                self.assertEqual(options[path]["kind"], "value")
                self.assertEqual(options[path]["key"], key)
                self.assertEqual(options[path]["codec"], "list")

    def test_open_project_on_startup_is_mapped(self):
        options = {option["path"]: option for option in self.schema["options"]}
        option = options[
            "preferences.general.startupSettings.openProjectOnStartup"
        ]

        self.assertEqual(option["kind"], "value")
        self.assertEqual(option["file"], "reaper.ini")
        self.assertEqual(option["section"], "reaper")
        self.assertEqual(option["key"], "loadlastproj")
        self.assertEqual(option["codec"], "integer")

    def test_item_fade_defaults_have_forward_and_reverse_metadata(self):
        options = {option["path"]: option for option in self.schema["options"]}
        prefix = "preferences.project.itemFadeDefaults"

        lengths = {
            f"{prefix}.defaultFadeInFadeOutLength": "deffadelen",
            f"{prefix}.defaultCrossfadeLength": "defsplitxfadelen",
            f"{prefix}.defaultStretchMarkerFadeSizeForNewItem": "stretchmarkerfade",
        }
        for path, key in lengths.items():
            with self.subTest(path=path):
                self.assertEqual(options[path]["kind"], "value")
                self.assertEqual(options[path]["key"], key)
                self.assertEqual(options[path]["codec"], "float")

        pixels = options[f"{prefix}.limitSplitCreatedFadeCrossfadeTo.pixels"]
        self.assertEqual(pixels["kind"], "value")
        self.assertEqual(pixels["key"], "splitmaxpix")
        self.assertEqual(pixels["codec"], "integer")

        booleans = {
            f"{prefix}.importedMediaItems.fadeInFadeOut": (65568, 65536, 32),
            f"{prefix}.recordedMediaItems.fadeInFadeOut": (16384, 0, 16384),
            f"{prefix}.splitMediaItems.fadeInFadeOut": (8, 0, 8),
            f"{prefix}.fixedLaneCompAreas": (128, 0, 128),
            f"{prefix}.limitSplitCreatedFadeCrossfadeTo.enable": (256, 256, 0),
            f"{prefix}.rightClickOnCrossfadeSetsFadeShapeForOnlyOneSideOfTheCrossfade": (
                16,
                16,
                0,
            ),
            f"{prefix}.applyFadeInFadeOutCrossfadePreferencesToMidiItems": (
                2,
                2,
                0,
            ),
        }
        for path, (mask, true_value, false_value) in booleans.items():
            with self.subTest(path=path):
                self.assertEqual(options[path]["kind"], "bitfield")
                self.assertEqual(options[path]["key"], "splitautoxfade")
                self.assertEqual(options[path]["mask"], mask)
                self.assertEqual(options[path]["valueType"], "bool")
                self.assertEqual(options[path]["trueValue"], true_value)
                self.assertEqual(options[path]["falseValue"], false_value)

        enums = {
            f"{prefix}.recordedMediaItems.overlap": (
                3072,
                {
                    "noCrossfade": 0,
                    "overlapAndCrossfade": 1024,
                    "respectToolbarAutoCrossfadeButton": 2048,
                },
            ),
            f"{prefix}.splitMediaItems.overlap": (
                513,
                {
                    "noCrossfade": 0,
                    "overlapAndCrossfade": 1,
                    "respectToolbarAutoCrossfadeButton": 512,
                },
            ),
            f"{prefix}.splitMediaItems.overlapCrossfadePosition": (
                393216,
                {"left": 131072, "center": 262144, "right": 0},
            ),
            f"{prefix}.trimContentBehindMediaEditsEnabled": (
                12288,
                {
                    "noCrossfade": 8192,
                    "overlapAndCrossfade": 4096,
                    "respectToolbarAutoCrossfadeButton": 0,
                },
            ),
            f"{prefix}.trimContentBehindRazorEditsEnabled": (
                32832,
                {
                    "noCrossfade": 0,
                    "overlapAndCrossfade": 64,
                    "respectToolbarAutoCrossfadeButton": 32768,
                },
            ),
        }
        for path, (mask, import_values) in enums.items():
            with self.subTest(path=path):
                option = options[path]
                self.assertEqual(option["mask"], mask)
                self.assertEqual(option["valueType"], "enum")
                self.assertEqual(option["importValues"], import_values)

    def test_audio_and_appearance_page_options_are_in_reverse_schema(self):
        options = {option["path"]: option for option in self.schema["options"]}
        expected_paths = {
            "preferences.appearance.tooltips.uiElements",
            "preferences.appearance.tooltips.itemsEnvelopes",
            "preferences.appearance.tooltips.envsOnHover",
            "preferences.appearance.tooltips.peakAndLoudnessValueWhenMouseIsOverMediaItems",
            "preferences.appearance.tooltips.delay",
            "preferences.appearance.fasterTextRendering",
            "preferences.appearance.drawVerticalTextBottomUp",
            "preferences.appearance.framelessFloatingToolbarWindows",
            "preferences.appearance.dontScaleToolbarButtonsBelow1to1",
            "preferences.appearance.dontScaleToolbarButtonsAbove1to1",
            "preferences.appearance.dontAnimateArmedActionToolbarButtons",
            "preferences.appearance.dontAnimateAnyToolbarButtons",
            "preferences.appearance.verticalSpaceAtBottomOfTrackNumber",
            "preferences.appearance.visualTrackSpacerSize",
            "preferences.appearance.limitTcpSpacerHeightToLaneSize",
            "preferences.appearance.antialiasedFadesAndEnvelopes",
            "preferences.appearance.horizontalGridLinesInAutomationLanes",
            "preferences.appearance.filledAutomationEnvelopes",
            "preferences.appearance.filledEnvelopesWhenDrawnOverMedia",
            "preferences.appearance.envelopePointSizeScaling",
            "preferences.appearance.scaleNonSelectedPoint",
            "preferences.appearance.hightlightEditCursorOverLastSelectedTrack",
            "preferences.appearance.showGuideLinesWhenEditing",
            "preferences.appearance.solidEdgeOnTimeSelectionHighlight",
            "preferences.appearance.solidEdgeOnLoopSelection",
            "preferences.appearance.displayVerticalLineAtMousePosition.enable",
            "preferences.appearance.displayVerticalLineAtMousePosition.snap",
            "preferences.appearance.playCursorWidth",
            "preferences.appearance.hideDockerTabsWhenSingleWindowAndSmallerThanPixels",
            "preferences.audio.closeAudioDeviceWhenStoppedAndApplicationIsInactive",
            "preferences.audio.closeAudioDeviceWhenInactiveAndTracksAreRecordArmed",
            "preferences.audio.closeAudioDeviceWhenInactiveAndReWireDevicesAreOpened",
            "preferences.audio.closeAudioDeviceWhenStoppedAndActive",
            "preferences.audio.warnWhenUnableToOpenAudioDevices",
            "preferences.audio.warnWhenUnableToOpenMidiDevices",
            "preferences.audio.warnWhenEnabledMidiDevicesAreNotPresent",
            "preferences.audio.autoBypassFxOnRecordArmAffectedTracksWhosePdcExceeds.enable",
            "preferences.audio.autoBypassFxOnRecordArmAffectedTracksWhosePdcExceeds.ms",
            "preferences.audio.onlyBypassWhileActuallyRecording",
            "preferences.audio.temporarilyBypassOversamplingOnRecordArmAffectedTrack",
            "preferences.audio.autoBypassFxEvenWhenFxConfigurationOpen",
            "preferences.audio.stopProcessingAudioWhileWarningOfFailedDiskWrites",
            "preferences.audio.virtualLoopbackAudioHardwareChannel",
            "preferences.audio.channelNamingMapping.inputChannelNameAliasingRemapping.enable",
            "preferences.audio.channelNamingMapping.outputChannelNameAliasingRemapping.enable",
            "preferences.audio.channelNamingMapping.showNonStandardStereoChannelPairs",
            "preferences.audio.channelNamingMapping.defaultMetronomeOutput",
        }
        self.assertEqual(expected_paths - set(options), set())

        snap = options[
            "preferences.appearance.displayVerticalLineAtMousePosition.snap"
        ]
        self.assertEqual(snap["key"], "guidelines2")
        self.assertEqual(snap["mask"], 224)
        self.assertEqual(
            snap["importValues"],
            {
                "doNotSnapIndicatorLine": 0,
                "respectToolbarSnapButton": 32,
                "ignoreSnapIfShiftKeyHeld": 96,
                "ignoreSnapIfControlKeyHeld": 160,
                "ignoreSnapIfShiftOrControlKeyHeld": 224,
            },
        )

        pdc = options[
            "preferences.audio.autoBypassFxOnRecordArmAffectedTracksWhosePdcExceeds.ms"
        ]
        self.assertEqual(pdc["key"], "pdcautobypassms")
        self.assertEqual(pdc["codec"], "float")

    def test_midi_editor_options_have_forward_and_reverse_metadata(self):
        options = {option["path"]: option for option in self.schema["options"]}
        prefix = "preferences.editingBehavior.midiEditor"

        density = options[f"{prefix}.eventsPerQuarterNoteWhenDrawingCcLanes.value"]
        density_zoom = options[
            f"{prefix}.eventsPerQuarterNoteWhenDrawingCcLanes.zoomDependent"
        ]
        self.assertEqual(density["key"], "midiccdensity")
        self.assertEqual(density["codec"]["decode"], "absolute")
        self.assertEqual(density_zoom["key"], "midiccdensity")
        self.assertEqual(density_zoom["codec"]["decode"], "negative")

        self.assertEqual(
            options[f"{prefix}.defaultShapeForCcSegment.shape"]["importValues"],
            {
                "square": 0,
                "linear": 1,
                "slowStartEnd": 2,
                "fastStart": 3,
                "fastEnd": 4,
                "bezier": 5,
            },
        )
        self.assertEqual(
            options[f"{prefix}.oneMidiEditorPer"]["importValues"],
            {"midiItem": 0, "project": 1, "track": 2},
        )
        self.assertEqual(
            options[f"{prefix}.behaviorForOpenItemsInBuiltInMidiEditor"][
                "importValues"
            ],
            {
                "openTheClickedMidiItemOnly": 20,
                "openAllSelectedMidiItems": 0,
                "openAllMidiOnTheSameTrack": 16,
                "openAllMidiInTheProject": 4,
            },
        )

        inactive = options[f"{prefix}.opacityOfInactiveSecondaryItem"]
        editable = options[f"{prefix}.editableSecondaryItems"]
        self.assertEqual(inactive["mask"], 251658240)
        self.assertEqual(inactive["valueType"], "assignments")
        self.assertEqual(
            inactive["importAssignments"]["67108864"][
                f"{prefix}.opacityOfInactiveSecondaryItem"
            ],
            0.5,
        )
        self.assertEqual(editable["mask"], 15728640)
        self.assertEqual(
            editable["importAssignments"]["8388608"][
                f"{prefix}.editableSecondaryItems"
            ],
            0.25,
        )

    def test_editing_behavior_options_have_forward_and_reverse_metadata(self):
        options = {option["path"]: option for option in self.schema["options"]}
        prefix = "preferences.editingBehavior"

        scalar_keys = {
            f"{prefix}.linkLoopPointsToTimeSelection": ("locklooptotime", "bool"),
            f"{prefix}.minimumTimeSelectionLoopRazorEditLength": (
                "minlooppx",
                "integer",
            ),
            f"{prefix}.transientDetection.settings.sensitivity": (
                "transientsensitivity",
                "float",
            ),
            f"{prefix}.transientDetection.settings.threshold": (
                "transientthreshold",
                "float",
            ),
        }
        for path, (key, codec) in scalar_keys.items():
            with self.subTest(path=path):
                self.assertEqual(options[path]["kind"], "value")
                self.assertEqual(options[path]["key"], key)
                self.assertEqual(options[path]["codec"], codec)

        bitfields = {
            f"{prefix}.moveEditCursorOn.timeSelectionChange": ("itemclickmovecurs", 1),
            f"{prefix}.moveEditCursorOn.razorEditChange": ("itemclickmovecurs", 512),
            f"{prefix}.moveEditCursorOn.pastingInsertingMedia": (
                "itemclickmovecurs",
                8,
            ),
            f"{prefix}.moveEditCursorOn.clickingFixedLaneCompArea": (
                "itemclickmovecurs",
                1024,
            ),
            f"{prefix}.moveEditCursorToEndOfRecordedItemsOnRecordStop": (
                "itemclickmovecurs",
                16,
            ),
            f"{prefix}.clearLoopPointsOnClickInRuler": ("itemclickmovecurs", 32),
            f"{prefix}.clearTimeSelectionWhenEditCursorMovesOnClickInArrangeView": (
                "itemclickmovecurs",
                64,
            ),
            f"{prefix}.automaticallyDeleteEmptyTracksCreatedByDraggingItemsBelowTheLastTrackAndBack": (
                "itemclickmovecurs",
                128,
            ),
            f"{prefix}.transientDetection.settings.useZeroCrossing": (
                "tabtotransflag",
                2,
            ),
            f"{prefix}.transientDetection.settings.displayThresholdInMediaItemsWhileThisWindowIsOpen": (
                "tabtotransflag",
                4,
            ),
            f"{prefix}.transientDetection.settings.mediaItemSelectionFollowsTabToTransition": (
                "tabtotransflag",
                8,
            ),
            f"{prefix}.transientDetection.settings.moveByAtLeast1PixelWhenNavigatingByTransient": (
                "tabtotransflag",
                32,
            ),
            f"{prefix}.transientDetection.tabThroughMidiNotes": ("tabtotransflag", 1),
            f"{prefix}.transientDetection.treatMediaItemEdgesAsTransient": (
                "tabtotransflag",
                16,
            ),
            f"{prefix}.clearExistingMediaItemEnvelopeSelectionWhenCreatingRazorEditArea": (
                "areasel",
                4,
            ),
            f"{prefix}.stretchingRazorEditAreaAddsStretchMarkersToAudioItems": (
                "areasel",
                1,
            ),
            f"{prefix}.allowDualTrimOnlyIfBothItemsAreSelected": ("relativeedges", 32),
            f"{prefix}.draggingTheSourceStartOffsetOfTheActiveTakeAdjustsTheOffsetForAllTakes": (
                "relativeedges",
                128,
            ),
            f"{prefix}.ifNoItemsAreSelectedSomeSplitTrimDeleteActionsAffectAllItemsAtTheEditCursor": (
                "relativeedges",
                256,
            ),
            f"{prefix}.normalizeActionsAffectAllTakesWithinAMediaItem": (
                "relativeedges",
                16384,
            ),
            f"{prefix}.automaticallyZoomToTimeSelectionWhenRunningSampleEditActions": (
                "relativeedges",
                262144,
            ),
            f"{prefix}.crossfadesStayTogetherDuringFadeEditsWhenTrimContentBehindMediaItemsIsEnabled": (
                "splitautoxfade",
                4,
            ),
            f"{prefix}.automaticallySelectRegionsMarkersWhenNavigatingViaActionOrJumpToTimeDialog": (
                "rulerlayout",
                2,
            ),
            f"{prefix}.upDownCycleActionsSkipNoRanking": ("itemranks", 256),
        }
        for path, (key, mask) in bitfields.items():
            with self.subTest(path=path):
                self.assertEqual(options[path]["kind"], "bitfield")
                self.assertEqual(options[path]["key"], key)
                self.assertEqual(options[path]["mask"], mask)

        self.assertEqual(
            options[f"{prefix}.takeMarkerRankingLevels"]["importValues"],
            {
                "fiveUpOneDown": 21,
                "fourUpOneDown": 20,
                "threeUpOneDown": 19,
                "twoUpOneDown": 18,
                "oneUpOneDown": 17,
                "fiveUpZeroDown": 5,
                "fourUpZeroDown": 4,
                "threeUpZeroDown": 3,
                "twoUpZeroDown": 2,
                "oneUpZeroDown": 1,
            },
        )
        self.assertEqual(options[f"{prefix}.takeMarkerRankingLevels"]["mask"], 31)
        skip_ranking = options[f"{prefix}.upDownCycleActionsSkipNoRanking"]
        self.assertEqual(skip_ranking["trueValue"], 0)
        self.assertEqual(skip_ranking["falseValue"], 256)

    def test_migrated_preferences_are_in_the_reverse_schema(self):
        paths = {option["path"] for option in self.schema["options"]}
        assignment_paths = {
            path
            for option in self.schema["options"]
            for assignments in (option.get("importAssignments") or {}).values()
            for path in assignments
        }
        managed = paths | assignment_paths

        expected = {
            "preferences.appearance.trackControlPanels.groupFxParametersWithInserts",
            "preferences.appearance.trackControlPanels.panFaderUnitDisplay",
            "preferences.appearance.trackControlPanels.volumeFaderRange.minimum",
            "preferences.appearance.zoomScrollOffset.verticalZoomCenter",
            "preferences.appearance.zoomScrollOffset.verticalScrollStep.trackHeight",
            "preferences.controlOscWeb.closeControlSurfaceDevicesWhenRendering",
            "preferences.controlOscWeb.controlSurfaceDisplayUpdateFrequency",
            "preferences.general.advancedUiSystemTweaks.cpuAffinity.cpuIndexes",
            "preferences.general.advancedUiSystemTweaks.uiScale",
            "preferences.general.keyboardMultitouch.multitouch.swipe.gearing",
            "preferences.general.languagePack",
            "preferences.general.paths.defaultProjectSavePath",
            "preferences.general.preventOsScreensaverWhenAudioActiveOrRendering",
            "preferences.general.startupSettings.skipAnimation",
            "preferences.project.backups.autoSave.autoSaveInterval.mode",
            "preferences.project.backups.whenSaving.preservePreviouslySavedVersionOfProjectAsProjectRppBak",
            "preferences.project.defaultProjectTemplate",
            "preferences.project.itemFadeDefaults.defaultCrossfadeLength",
            "preferences.project.itemFadeDefaults.defaultCrossfadeShape",
            "preferences.project.itemFadeDefaults.defaultFadeInFadeOutLength",
            "preferences.project.itemFadeDefaults.defaultFadeInFadeOutShape",
            "preferences.project.itemFadeDefaults.defaultStretchMarkerFadeSizeForNewItem",
            "preferences.project.itemFadeDefaults.applyFadeInFadeOutCrossfadePreferencesToMidiItems",
            "preferences.project.itemFadeDefaults.fixedLaneCompAreas",
            "preferences.project.itemFadeDefaults.importedMediaItems.fadeInFadeOut",
            "preferences.project.itemFadeDefaults.limitSplitCreatedFadeCrossfadeTo.enable",
            "preferences.project.itemFadeDefaults.limitSplitCreatedFadeCrossfadeTo.pixels",
            "preferences.project.itemFadeDefaults.recordedMediaItems.fadeInFadeOut",
            "preferences.project.itemFadeDefaults.recordedMediaItems.overlap",
            "preferences.project.itemFadeDefaults.rightClickOnCrossfadeSetsFadeShapeForOnlyOneSideOfTheCrossfade",
            "preferences.project.itemFadeDefaults.splitMediaItems.fadeInFadeOut",
            "preferences.project.itemFadeDefaults.splitMediaItems.overlap",
            "preferences.project.itemFadeDefaults.splitMediaItems.overlapCrossfadePosition",
            "preferences.project.itemFadeDefaults.trimContentBehindMediaEditsEnabled",
            "preferences.project.itemFadeDefaults.trimContentBehindRazorEditsEnabled",
            "preferences.project.itemLoopDefaults.loopSourceFor.gluedItems",
            "preferences.project.itemLoopDefaults.loopSourceFor.importedItems",
            "preferences.project.itemLoopDefaults.loopSourceFor.midiItems",
            "preferences.project.itemLoopDefaults.loopSourceFor.recordedItems",
            "preferences.project.itemLoopDefaults.timeSelectionAutoPunchAudioRecordingCreatesLoopableSelection",
            "preferences.project.projectLoading.promptWhenFilesAreNotFound",
            "preferences.project.projectSaving.saveNewVersionSuffix",
            "preferences.project.trackSendDefaults.fixedItemLanes",
        }

        self.assertEqual(expected - managed, set())
        self.assertNotIn("preferences.controlOscWeb.controlSurfaces", managed)

    def test_plugin_pages_import(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "reaper.ini").write_text(
                "[REAPER]\nvstfullstate=6439233\nvst_scan=2\nfxenvinterp=1.5\n"
                "lv2_opts=8\nara=2\nreascript=19\nreascriptwatchms=1500\n"
                "pythonlibdll64=libpython3.13.so\n"
                "[reaimgui]\nnosavedsettings=1\ndockingnosplit=0\n"
            )
            (root / "reaper-extensions.ini").write_text(
                "[reaper_extensions_disable]\nreaper_Example.so=0\nother.so=1\n"
            )
            output = subprocess.check_output(
                [
                    sys.executable, os.environ["REAPER2NIX_SCRIPT"], directory,
                    "--schema", SCHEMA_PATH, "--options", "programs.reaper.preferences.plugIns",
                ],
                text=True,
            )
        for setting in [
            "preZeroOutputBuffers = false;",
            "automationRateMs = 1.5;",
            "scanOnStartup = false;",
            'knobMode = "relative";',
            'parameterAutomationNotifications = "processAll";',
            "bypassAudioWhileOpeningConfig = true;",
            "appendMidi = false;",
            "poolEdits = false;",
            "clearConsoleOnEmptyMessage = false;",
            "ideWatchIntervalMs = 1500;",
            'libraryName = "libpython3.13.so";',
            "restoreWindowSettings = false;",
            "enableWindowSplitting = true;",
            '"reaper_Example.so" = true;',
            '"other.so" = false;',
        ]:
            self.assertIn(setting, output)

    def test_appearance_submenus_import(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "reaper.ini").write_text(
                "[REAPER]\nitemicons=45793751\nrelativeedges=169985\n"
                "peaksedges=4037\nsampleedges=33\ntinttcp=1585\n"
                "vscrollflag=4\nvuupdfreq=60\nnometers=1028\nmidivu=2\n"
            )
            (root / "reaper-env-colors.ini").write_text(
                'COLOR 1 "Volume OR Pan" 20a0ff\r\nCOLOR 0 Wet ffaa00\r\n'
            )
            output = subprocess.check_output(
                [
                    sys.executable, os.environ["REAPER2NIX_SCRIPT"], directory,
                    "--schema", SCHEMA_PATH, "--options", "programs.reaper.preferences.appearance",
                ],
                text=True,
            )
        for setting in [
            'volumeControls = "both";',
            'itemProperties = "resampledOrPhaseInverted";',
            'showFadeInOutHandle = "belowWidth";',
            "fadeStartEndLine = false;",
            'sampleView = "dotsAndSinc";',
            'displayMidiCcLanesInArrangeView = "combined";',
            "limitHorizontalZoomScrollToProjectStart = false;",
            "disableMousewheelVerticalZoomForTracksThatArePinnedInArrangeView = true;",
            "meterUpdateFrequency = 60;",
            "displayPreFaderLevels = true;",
            "showMidiOutputActivityOnTrackMeter = false;",
            'color = "#20a0ff";',
            'color = "#ffaa00";',
            "enable = false;",
        ]:
            self.assertIn(setting, output)
        self.assertLess(output.index('match = "Volume OR Pan";'), output.index('match = "Wet";'))

    def test_ruler_grid_import(self):
        with tempfile.TemporaryDirectory() as directory:
            target = Path(directory) / "reaper.ini"
            for layout, visibility in [
                (0, "both"),
                (32, "neither"),
                (1048576, "regionsOnly"),
                (1048608, "markersOnly"),
            ]:
                with self.subTest(visibility=visibility):
                    target.write_text(
                        f"[REAPER]\nrulerlayout={layout | 66}\nvgrid=684036\n"
                        "rulerlabelspacing=75\ngriddot=0\ngridinbg=2\ngridinbg2=1\n"
                    )
                    output = subprocess.check_output(
                        [
                            sys.executable, os.environ["REAPER2NIX_SCRIPT"], str(target),
                            "--schema", SCHEMA_PATH,
                            "--options", "programs.reaper.preferences.appearance.rulerGrid",
                        ],
                        text=True,
                    )
                    self.assertIn(f'regionsAndMarkers = "{visibility}";', output)
                    self.assertIn("timeSignatureChanges = false;", output)
                    self.assertIn("shadeEvery = 10;", output)
                    self.assertIn("shadeEvery = 4;", output)
                    self.assertIn("resetGridLabelsAndShadingAtTheStartOfEachRegion = true;", output)
                    self.assertIn("rulerLabelSpacing = 75;", output)
                    self.assertIn("dottedGridLines = false;", output)
                    self.assertIn("gridLines = 2;", output)
                    self.assertIn("markerLines = 1;", output)

    def test_every_bitfield_has_reverse_decoding_metadata(self):
        incomplete = [
            option["path"]
            for option in self.schema["options"]
            if option["kind"] == "bitfield" and option["valueType"] is None
        ]
        self.assertEqual(incomplete, [])


@unittest.skipUnless(os.environ.get("MACOS_SCHEMA"), "macOS mapping fixtures required")
class MacosAdvancedUiTests(unittest.TestCase):
    def test_masks_values_and_import_round_trip(self):
        schema = json.loads(Path(os.environ["MACOS_SCHEMA"]).read_text())
        prefix = "preferences.general.advancedUiSystemTweaks."
        options = {o["path"][len(prefix):]: o for o in schema["options"] if o["path"].startswith(prefix)}
        self.assertNotIn("allowMacosDarkMode", options)
        for name, key, mask, true_value in [
            ("roundedMacosButtons", "osx_style", 1, 1),
            ("useLargerListViewMarginsOnBigSur", "osx_style", 2, 2),
            ("mainWindowFullscreenButtonUsesReaperNativeFullscreen", "osxdisplayoptions", 32, 32),
            ("allowRetinaDrawing", "osxdisplayoptions", 2, 0),
            ("throttleMouseEvents.wheel", "osxdisplayoptions", 64, 64),
            ("throttleMouseEvents.swipe", "osxdisplayoptions", 128, 128),
            ("throttleMouseEvents.move", "osxdisplayoptions", 256, 256),
        ]:
            self.assertEqual(options[name]["key"], key)
            self.assertEqual(options[name]["mask"], mask)
            self.assertEqual(options[name]["trueValue"], true_value)
            self.assertEqual(options[name]["falseValue"], mask ^ true_value)
        self.assertEqual(options["dialogWindowScaling"]["mask"], 768)

        cases = json.loads(Path(os.environ["MACOS_CASES"]).read_text())
        for i, case in enumerate(cases):
            with self.subTest(case=i), tempfile.TemporaryDirectory() as directory:
                target = Path(directory) / "reaper.ini"
                target.write_text("[reaper]\nosx_style=65535\nosxdisplayoptions=65535\n")
                subprocess.run([sys.executable, os.environ["MACOS_WRITER"], str(target),
                                directory + "/state.json", case["payload"]], check=True)
                ini = configparser.ConfigParser(); ini.read(target)
                self.assertEqual(int(ini["reaper"]["osx_style"]), (65535 & ~771) | [768, 3, 259, 515][i])
                self.assertEqual(int(ini["reaper"]["osxdisplayoptions"]), (65535 & ~482) | (2 if i == 0 else 480))
                self.assertEqual(int(ini["reaper"]["fsautohidedock"]), int(i != 0))
                self.assertEqual(int(ini["reaper"]["osxnomiddlemancocoa"]), [0, -1, 1, 0][i])
                self.assertEqual(int(ini["reaper"]["windowflags"]), i)
                output = subprocess.check_output([sys.executable, os.environ["MACOS_IMPORTER"], str(target),
                    "--schema", os.environ["MACOS_SCHEMA"], "--options", "programs.reaper." + prefix[:-1]], text=True)
                for key, value in case["values"].items():
                    if key == "allowMacosDarkMode": continue
                    entries = value.items() if isinstance(value, dict) else [(key, value)]
                    for name, val in entries:
                        encoded = str(val).lower() if isinstance(val, bool) else json.dumps(val)
                        self.assertIn(f"{name} = {encoded};", output)

    def test_omitted_macos_keys_import_zero_defaults(self):
        with tempfile.TemporaryDirectory() as directory:
            target = Path(directory) / "reaper.ini"; target.write_text("[reaper]\n")
            output = subprocess.check_output([sys.executable, os.environ["MACOS_IMPORTER"], str(target),
                "--schema", os.environ["MACOS_SCHEMA"], "--options",
                "programs.reaper.preferences.general.advancedUiSystemTweaks"], text=True)
            for expected in ['dialogWindowScaling = "default";', 'displayUpdates = "automatic";',
                             'allowRetinaDrawing = true;', 'roundedMacosButtons = false;',
                             'autoHideDockWhenFullscreen = false;', 'modalWindowPositioning = 0;']:
                self.assertIn(expected, output)
            self.assertNotIn("allowMacosDarkMode", output)
            self.assertNotIn("uiScale =", output)


if __name__ == "__main__":
    unittest.main()
