## programs\.reaper\.preferences\.appearance\.antialiasedFadesAndEnvelopes

Draw smooth item fadein/fadeout curves and automation envelopes\. No meaningful performance penalty\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.displayVerticalLineAtMousePosition\.enable

Draw a vertical line to indicate the mouse position in the arrange view\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.displayVerticalLineAtMousePosition\.snap

Draw a vertical line to indicate the mouse position in the arrange view\.

_Type:_
null or one of “doNotSnapIndicatorLine”, “ignoreSnapIfControlKeyHeld”, “ignoreSnapIfShiftKeyHeld”, “ignoreSnapIfShiftOrControlKeyHeld”, “respectToolbarSnapButton”

_Default:_

```nix
null
```

_Example:_

```nix
"respectToolbarSnapButton"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.dontAnimateAnyToolbarButtons

Disable all toolbar animations\. Animations can be configured per-button in the toolbar context menu, under ‘Customize toolbar’\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.dontAnimateArmedActionToolbarButtons

Disable animations for armed toolbar buttons\. Animations can be configured per-button in the toolbar context menu, under ‘Customize toolbar’\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.dontScaleToolbarButtonsAbove1to1

When changing the size of the toolbar or floating toolbar, don’t allow buttons to be drawn larger than the size of their underlying theme images\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.dontScaleToolbarButtonsBelow1to1

When changing the size of the toolbar or floating toolbar, don’t allow buttons to be drawn smaller than the size of their underlying theme images\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.drawVerticalTextBottomUp

When drawing vertical text in the theme (for example, track names or meter scale numbers), draw from bottom to top rather than top to bottom\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.envelopeColors

Ordered envelope color overrides\. Each rule matches an envelope name
using REAPER’s filter syntax\. Existing unmanaged rules are retained\.

_Type:_
list of (submodule)

_Default:_

```nix
[ ]
```

_Example:_

```nix
[
  {
    color = "#20a0ff";
    match = "Volume OR Pan";
  }
]
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/envelope-colors\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/envelope-colors.nix)

## programs\.reaper\.preferences\.appearance\.envelopeColors\.\*\.enable

Enable this envelope color override\.

_Type:_
boolean

_Default:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/envelope-colors\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/envelope-colors.nix)

## programs\.reaper\.preferences\.appearance\.envelopeColors\.\*\.color

Envelope color in \#RRGGBB format\.

_Type:_
string matching the pattern \#\[0-9a-fA-F]{6}

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/envelope-colors\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/envelope-colors.nix)

## programs\.reaper\.preferences\.appearance\.envelopeColors\.\*\.match

Envelope name filter\. Leave at least one quote delimiter available\.

_Type:_
(optionally newline-terminated) single-line string

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/envelope-colors\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/envelope-colors.nix)

## programs\.reaper\.preferences\.appearance\.envelopePointSizeScaling

Adjust size of all envelope points - 1\.0 is the default, 1\.5 might be easier to see\.

_Type:_
null or signed integer or floating point number

_Default:_

```nix
null
```

_Example:_

```nix
1.5
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.fadesCrossfades\.allowMouseToTarget\.fadeInOutCurve

Allow the mouse to target the fade-in or fade-out curve\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades.nix)

## programs\.reaper\.preferences\.appearance\.fadesCrossfades\.allowMouseToTarget\.fadeStartEndLine

Allow the mouse to target the fade start or end line\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades.nix)

## programs\.reaper\.preferences\.appearance\.fadesCrossfades\.allowMouseToTarget\.sCurveForAllFadeShapes

Target the S-curve via the bottom half of any fade shape\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades.nix)

## programs\.reaper\.preferences\.appearance\.fadesCrossfades\.applyColorsToCrossfadedAreaOnly

Apply crossfade editor theme colors only to the crossfaded area in the arrange view\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades.nix)

## programs\.reaper\.preferences\.appearance\.fadesCrossfades\.fadeInOutHandleMaximumWidth

Fade width threshold in pixels for the belowWidth setting\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
16
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades.nix)

## programs\.reaper\.preferences\.appearance\.fadesCrossfades\.hideFadeCurveHandles\.minimumHeight

Minimum fade height in pixels for showing curve handles\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
40
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades.nix)

## programs\.reaper\.preferences\.appearance\.fadesCrossfades\.hideFadeCurveHandles\.minimumWidth

Minimum fade width in pixels for showing curve handles\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
48
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades.nix)

## programs\.reaper\.preferences\.appearance\.fadesCrossfades\.preventEditingFadeInOut\.minimumHeight

Minimum item height in pixels for editing fades\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
12
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades.nix)

## programs\.reaper\.preferences\.appearance\.fadesCrossfades\.preventEditingFadeInOut\.minimumWidth

Minimum item width in pixels for editing fades\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
32
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades.nix)

## programs\.reaper\.preferences\.appearance\.fadesCrossfades\.showCrossfadeHandle

When to show the crossfade handle\.

_Type:_
null or ((one of “always”, “whenNotVerticallyAligned”) or (one of 131072, 0) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
"always"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades.nix)

## programs\.reaper\.preferences\.appearance\.fadesCrossfades\.showFadeCurveHandle

Show the fade curve handle\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades.nix)

## programs\.reaper\.preferences\.appearance\.fadesCrossfades\.showFadeInOutHandle

When to show the fade-in or fade-out handle\.

_Type:_
null or ((one of “always”, “belowWidth”, “never”) or (one of 65536, 32768, 0) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
"belowWidth"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades.nix)

## programs\.reaper\.preferences\.appearance\.fadesCrossfades\.showSCurveHandleForAllFadeShapes

Show the S-curve handle for all fade shapes\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades.nix)

## programs\.reaper\.preferences\.appearance\.fadesCrossfades\.useCrossfadeEditorThemeColors

Use crossfade editor theme colors when editing crossfades with the mouse\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/fades-crossfades.nix)

## programs\.reaper\.preferences\.appearance\.fasterTextRendering

Cache rendered font glyphs, which can improve drawing performance significantly vs FreeType\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.filledAutomationEnvelopes

Fill automation envelopes with color, for easier reading but a slight performance penalty\. (Media item fade area curve fills use a theme setting\.)

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.filledEnvelopesWhenDrawnOverMedia

Fill automation envelopes with color when drawing envelopes over media, for easier reading but a slight performance penalty\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.framelessFloatingToolbarWindows

Floating toolbars, and the Toolbar Docker, can be displayed without a window frame, for a smaller appearance\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.hideDockerTabsWhenSingleWindowAndSmallerThanPixels

Set the minimum size in pixels where a single tab will be displayed in a docker\. Below this size, a minimal handle will be displayed\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
300
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.hightlightEditCursorOverLastSelectedTrack

By default, the edit cursor will display a highlight over the last selected track, to indicate where pasted content will go\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.horizontalGridLinesInAutomationLanes

Show horizontal grid lines in envelope lanes, height permitting\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.limitTcpSpacerHeightToLaneSize

Spacers in the TCP will shrink so that they are not larger thant he following panel’s lane size\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.mediaItemButtons\.displayButtons\.automationEnvelopes

Show the envelope button for active take envelopes\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons.nix)

## programs\.reaper\.preferences\.appearance\.mediaItemButtons\.displayButtons\.grouped

Show the grouping button for grouped items\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons.nix)

## programs\.reaper\.preferences\.appearance\.mediaItemButtons\.displayButtons\.itemProperties

When to display the item properties button\.

_Type:_
null or ((one of “always”, “never”, “phaseInverted”, “resampled”, “resampledOrPhaseInverted”) or (one of 2048, 4096, 2101248, 0, 2097152) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
"resampledOrPhaseInverted"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons.nix)

## programs\.reaper\.preferences\.appearance\.mediaItemButtons\.displayButtons\.itemTimebase

Show the timebase button always, only for track or item overrides, or never\.

_Type:_
null or ((one of “always”, “never”, “whenOverridden”) or (one of 4194304, 0, 8388608) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
"whenOverridden"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons.nix)

## programs\.reaper\.preferences\.appearance\.mediaItemButtons\.displayButtons\.locked

Show the lock button on locked items\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons.nix)

## programs\.reaper\.preferences\.appearance\.mediaItemButtons\.displayButtons\.muted

Show the mute button on muted items\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons.nix)

## programs\.reaper\.preferences\.appearance\.mediaItemButtons\.displayButtons\.noActiveEnvelopes

Show the envelope button when no envelopes are active\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons.nix)

## programs\.reaper\.preferences\.appearance\.mediaItemButtons\.displayButtons\.noFx

Show the FX button for takes without effects\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons.nix)

## programs\.reaper\.preferences\.appearance\.mediaItemButtons\.displayButtons\.noNotes

Show the notes button on items without notes\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons.nix)

## programs\.reaper\.preferences\.appearance\.mediaItemButtons\.displayButtons\.notLocked

Show the lock button on unlocked items\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons.nix)

## programs\.reaper\.preferences\.appearance\.mediaItemButtons\.displayButtons\.notMuted

Show the mute button on unmuted items\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons.nix)

## programs\.reaper\.preferences\.appearance\.mediaItemButtons\.displayButtons\.notes

Show the notes button on items with notes\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons.nix)

## programs\.reaper\.preferences\.appearance\.mediaItemButtons\.displayButtons\.perTakeFx

Show the FX button for takes with effects\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons.nix)

## programs\.reaper\.preferences\.appearance\.mediaItemButtons\.displayButtons\.pooledMidiAra

Show the pooled MIDI or ARA button\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons.nix)

## programs\.reaper\.preferences\.appearance\.mediaItemButtons\.hideButtonsWhenTakeHeightIsLessThan

Hide buttons below this take height in pixels\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
32
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons.nix)

## programs\.reaper\.preferences\.appearance\.mediaItemButtons\.itemVolumeHandle

Position of 0 dB when the item volume handle is visible\.

_Type:_
null or ((one of “center”, “top”) or (one of 1, 0) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
"center"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons.nix)

## programs\.reaper\.preferences\.appearance\.mediaItemButtons\.volumeControls

Show the volume knob, item volume handle, both controls, or neither\.

_Type:_
null or ((one of “both”, “handle”, “knob”, “neither”) or (one of 1064960, 0, 16384, 1048576) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
"both"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-item-buttons.nix)

## programs\.reaper\.preferences\.appearance\.mediaItems\.automaticallyColorAnyMediaItemsThatSharePooledMidiEvents

Automatically color any media items that share pooled MIDI events\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-items\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-items.nix)

## programs\.reaper\.preferences\.appearance\.mediaItems\.automaticallyColorAnyRecordingPassThatAddsTakesOrLanes

Automatically color any recording pass that adds takes or lanes\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-items\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-items.nix)

## programs\.reaper\.preferences\.appearance\.mediaItems\.displayMediaItemGainIfSet

Display media item gain if set\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-items\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-items.nix)

## programs\.reaper\.preferences\.appearance\.mediaItems\.displayMediaItemPitchPlayrateIfSet

Display media item pitch/playrate if set\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-items\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-items.nix)

## programs\.reaper\.preferences\.appearance\.mediaItems\.displayMediaItemTakeName

Display media item take name\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-items\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-items.nix)

## programs\.reaper\.preferences\.appearance\.mediaItems\.drawLabelsAboveTheItemWhenMediaItemHeightIsMoreThan\.enable

Draw labels above the item when media item height is more than\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-items\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-items.nix)

## programs\.reaper\.preferences\.appearance\.mediaItems\.drawLabelsAboveTheItemWhenMediaItemHeightIsMoreThan\.pixels

Media item height threshold in pixels\. Retained independently of the enable checkbox; zero is allowed\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
28
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-items\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-items.nix)

## programs\.reaper\.preferences\.appearance\.mediaItems\.drawLabelsOverSolidBackgroundForEasierReading

Draw labels over solid background for easier reading\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-items\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-items.nix)

## programs\.reaper\.preferences\.appearance\.mediaItems\.drawSelectionIndicatorOnItems

Draw selection indicator on items\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-items\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-items.nix)

## programs\.reaper\.preferences\.appearance\.mediaItems\.fasterLessPreciseItemBackgroundDisplayRequiresThemeReload

Faster/less precise item background display (requires theme reload)\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-items\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-items.nix)

## programs\.reaper\.preferences\.appearance\.mediaItems\.hideLabelsWhenMediaItemHeightIsLessThan

Hide labels below this media item height, in whole pixels\. Zero disables this height threshold\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
28
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-items\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-items.nix)

## programs\.reaper\.preferences\.appearance\.mediaItems\.itemTakeRatePitch

Item take rate/pitch label format: Normal labels, Abbreviate, or Numbers only\.

_Type:_
null or one of “abbreviate”, “normalLabels”, “numbersOnly”

_Default:_

```nix
null
```

_Example:_

```nix
"normalLabels"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-items\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-items.nix)

## programs\.reaper\.preferences\.appearance\.mediaItems\.maximumStretchMarkerHandleSize\.percentOfTakeHeight

Maximum stretch marker handle size as a whole percentage of take height, from 1 to 30\. REAPER also limits the size by the pixel maximum\.

_Type:_
null or integer between 1 and 30 (both inclusive)

_Default:_

```nix
null
```

_Example:_

```nix
12
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-items\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-items.nix)

## programs\.reaper\.preferences\.appearance\.mediaItems\.maximumStretchMarkerHandleSize\.pixels

Maximum stretch marker handle size in whole pixels, from 1 to 100\. REAPER also limits the size by the percentage of take height\.

_Type:_
null or integer between 1 and 100 (both inclusive)

_Default:_

```nix
null
```

_Example:_

```nix
6
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-items\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-items.nix)

## programs\.reaper\.preferences\.appearance\.mediaItems\.showLabelsForItemsWhenItemEdgesAreNotVisible

Show labels for items when item edges are not visible\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/media-items\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/media-items.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.antialiasedPeakAndWaveformDrawing

Antialias peaks and waveforms when the theme permits\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.displayMidi\.programNames

Display MIDI program names\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.displayMidi\.textEvents

Display MIDI text events\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.displayMidiCcLanesInArrangeView

Show no CC data, the first lane visible in the MIDI editor, one combined lane or multiple lanes when space permits\.

_Type:_
null or ((one of “combined”, “firstVisible”, “multipleWhenSpacePermits”, “none”) or (one of 64, 32, 0, 96) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
"combined"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.displayPeaks

Display media item peaks\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.displayWhileRecording

Display peaks while recording\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.drawEdges\.midiEvents

Draw edges on MIDI events when the theme permits\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.drawEdges\.peaks

Draw edges on peaks when the theme permits\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.drawEdges\.waveforms

Draw edges on waveforms when the theme permits\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.drawFaintPeaksInAutomationEnvelopeLanes

Draw faint peaks in automation envelope lanes\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.drawFaintPeaksInFolderTracks

Draw faint peaks in folder tracks\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.drawWaveformZeroLinesAbovePeaks

Draw waveform zero lines above peaks and waveforms\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.fillWaveformsToZeroLine

Fill waveforms to the zero line\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.highResolutionSpectrogram\.enable

Display a high-resolution spectrogram when zoomed in using spectrogram view\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.highResolutionSpectrogram\.maximumArrangeViewWidth

Maximum arrange view width in seconds for high-resolution spectrograms\.

_Type:_
null or integer between 1 and 600 (both inclusive)

_Default:_

```nix
null
```

_Example:_

```nix
30
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.highResolutionSpectrogram\.minimumItemHeight

Minimum item height as a percentage of the arrange view\.

_Type:_
null or integer between 1 and 100 (both inclusive)

_Default:_

```nix
null
```

_Example:_

```nix
35
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.highlightSampleEditsEvenWhenZoomedOut

Highlight sample edits even when zoomed out\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.minimumHeight

Minimum height in pixels for displaying peaks\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
12
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.onlyDisplayPeaksForSelectedTracks

Only display peaks for selected tracks\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.onlyDisplayPeaksForSoloedOrUnmutedTracksAndItems

Only display peaks on tracks and items that are soloed or unmuted\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.sampleView

How to draw individual samples\.

_Type:_
null or ((one of “dotsAndLines”, “dotsAndSinc”, “filledSamples”, “outlinedSamples”, “sincSmoothed”, “smooth”, “steppedSamples”) or (one of 0, 33, 2, 4, 32, 16, 8) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
"dotsAndSinc"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.scalePeaksByPreFxVolumePanAndPerTakeEnvelopes

Scale peaks by pre-FX volume, pan and per-take envelopes\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.tintMediaItemBackground\.itemColor

Tint item backgrounds with the item color when the theme permits\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.tintMediaItemBackground\.takeColor

Tint item backgrounds with the take color when the theme permits\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.tintMediaItemBackground\.trackColor

Tint item backgrounds with the track color when the theme permits\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.tintMediaItemWaveformPeaks\.itemColor

Tint waveform peaks with the item color when the theme permits\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.tintMediaItemWaveformPeaks\.takeColor

Tint waveform peaks with the take color when the theme permits\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.tintMediaItemWaveformPeaks\.trackColor

Tint waveform peaks with the track color when the theme permits\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.tintStrength\.selected

Selected item background tint strength when the theme permits\.

_Type:_
null or integer between 0 and 4 (both inclusive)

_Default:_

```nix
null
```

_Example:_

```nix
3
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.peaksWaveforms\.tintStrength\.unselected

Unselected item background tint strength when the theme permits\.

_Type:_
null or integer between 0 and 4 (both inclusive)

_Default:_

```nix
null
```

_Example:_

```nix
1
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/peaks-waveforms.nix)

## programs\.reaper\.preferences\.appearance\.playCursorWidth

Width of play cursor in pixels\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
2
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.allowResizingRulerSmallEnoughToHideAllMarkersOrRegions

Allow resizing the ruler small enough to hide all markers or regions\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.collapseRulerLanesWhenRulerIsTooSmallToDisplayThem

Collapse ruler lanes when the ruler is too small to display them\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.displayMarkersWithSquareEdges

Display markers with square edges\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.displayRegionNumberNameWhenRegionEdgeIsNotVisible

Display the region number and name when the region edge is not visible\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.displayRegionsWithSquareEdges

Display regions with square edges\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.divideArrangeViewVerticallyWhenRulerDisplaysBeats\.enable

Use the theme’s odd and even track colors to divide the arrange view vertically when the ruler displays beats\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.divideArrangeViewVerticallyWhenRulerDisplaysBeats\.shadeEvery

Shading interval in measures\. Use 0 for zoom-dependent shading\.

_Type:_
null or integer between 0 and 4095 (both inclusive)

_Default:_

```nix
null
```

_Example:_

```nix
4
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.divideArrangeViewVerticallyWhenRulerDisplaysTimeFramesOrSamples\.enable

Use the theme’s odd and even track colors to divide the arrange view vertically when the ruler displays time, frames, or samples\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.divideArrangeViewVerticallyWhenRulerDisplaysTimeFramesOrSamples\.shadeEvery

Shading interval in seconds\. Use 0 for zoom-dependent shading\.

_Type:_
null or integer between 0 and 4095 (both inclusive)

_Default:_

```nix
null
```

_Example:_

```nix
4
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.dottedGridLines

Draw dotted grid lines\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.gridLines

Where to draw grid lines relative to media items\.

_Type:_
null or ((one of 0, 1, 2) or (one of “overItems”, “throughItems”, “underItems”) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
reaperAppearance.rulerGrid.linePosition.throughItems
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.hideMarkerNumberIfMarkerIsNamed

Hide the marker number if the marker is named\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.hideRegionNumberIfRegionIsNamed

Hide the region number if the region is named\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.markerLines

Where to draw marker lines relative to media items\.

_Type:_
null or ((one of 0, 1, 2) or (one of “overItems”, “throughItems”, “underItems”) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
reaperAppearance.rulerGrid.linePosition.overItems
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.resetGridLabelsAndShadingAtTheStartOfEachRegion

Reset grid labels and shading at the start of each region\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.resizeRulerWhenLaneCountChanges

Resize the ruler when the lane count changes\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.rulerLabelSpacing

Spacing between ruler labels, from 0 (closest) to 100 (widest)\. Reset selects 50\.

_Type:_
null or integer between 0 and 100 (both inclusive)

_Default:_

```nix
null
```

_Example:_

```nix
50
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.showInArrangeView\.regionsAndMarkers

Show both regions and markers, regions only, markers only, or neither in the arrange view\.

_Type:_
null or ((one of 0, 1048608, 32, 1048576) or (one of “both”, “markersOnly”, “neither”, “regionsOnly”) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
reaperAppearance.rulerGrid.regionsAndMarkers.both
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.rulerGrid\.showInArrangeView\.timeSignatureChanges

Show time signature changes in the arrange view\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/ruler-grid.nix)

## programs\.reaper\.preferences\.appearance\.scaleNonSelectedPoint

Adjust size of unselected envelope points (relative to selected points)

_Type:_
null or signed integer or floating point number

_Default:_

```nix
null
```

_Example:_

```nix
1.5
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.showGuideLinesWhenEditing

By default, the edit cursor will display a highlight over the last selected track, to indicate where pasted content will go\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.solidEdgeOnLoopSelection

Draw solid lines through the arrange view at the edges of the loop selection, for a slight performance penalty\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.solidEdgeOnTimeSelectionHighlight

Draw solid lines at the edges of the time selection\. In the theme, set the time selection fill mode alpha to zero for a minor performance improvement\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.tooltips\.delay

The mouse hover delay before tooltips appear, in milliseconds\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
200
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.tooltips\.envsOnHover

If tooltips are enabled for envelopes, show the tooltip when hovering the mouse over an envelope\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.tooltips\.itemsEnvelopes

Enable tooltips when editing items or envelopes\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.tooltips\.peakAndLoudnessValueWhenMouseIsOverMediaItems

Enable peak value and loudness (if peaks settings are configured to calculate loudness) tooltip when hovering the mouse over a media item\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.tooltips\.uiElements

Enable tooltips on the UI elements\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.trackControlPanels\.alignTcpControlsWhenTrackIconsOrFixedItemLanesAreUsed

Whether TCP controls are aligned when track icons or fixed item lanes are used\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels.nix)

## programs\.reaper\.preferences\.appearance\.trackControlPanels\.allowReorderingEmptySlotsInTcpMcpFxLists

Whether reordering and empty slots are allowed in TCP/MCP FX lists\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels.nix)

## programs\.reaper\.preferences\.appearance\.trackControlPanels\.fixedLaneCollapseButtonChangesDisplay

Fixed lane display mode toggled by the fixed lane collapse button\.

_Type:_
null or ((one of 0, 1024) or (one of “bigSmallLanes”, “oneManyLanes”) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
reaperAppearance.trackControlPanels.fixedLaneCollapseButtonChangesDisplay.bigSmallLanes
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels.nix)

## programs\.reaper\.preferences\.appearance\.trackControlPanels\.folderCollapseButtonCyclesTrackHeights

Track height cycle used by the folder collapse button\.

_Type:_
null or ((one of 512, 768, 0, 256) or (one of “normalCollapsed”, “normalHidden”, “normalSmallCollapsed”, “normalSmallHidden”) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
reaperAppearance.trackControlPanels.folderCollapseButtonCyclesTrackHeights.normalSmallCollapsed
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels.nix)

## programs\.reaper\.preferences\.appearance\.trackControlPanels\.groupFxParametersWithInserts

Whether FX parameters are grouped with their inserts\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels.nix)

## programs\.reaper\.preferences\.appearance\.trackControlPanels\.groupSendsWithFxInserts

Whether sends are grouped with before/after FX inserts\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels.nix)

## programs\.reaper\.preferences\.appearance\.trackControlPanels\.panFaderUnitDisplay

TCP pan fader unit display mode\.

_Type:_
null or one of 0, 1

_Default:_

```nix
null
```

_Example:_

```nix
reaperAppearance.trackControlPanels.panFaderUnitDisplay.percent100
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels.nix)

## programs\.reaper\.preferences\.appearance\.trackControlPanels\.setTrackLabelBackgroundToCustomTrackColors

Whether track label backgrounds are set to custom track colors\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels.nix)

## programs\.reaper\.preferences\.appearance\.trackControlPanels\.showFxInserts

Whether FX inserts are shown in the track control panel when size permits\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels.nix)

## programs\.reaper\.preferences\.appearance\.trackControlPanels\.showSends

Whether sends are shown in the track control panel when size permits\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels.nix)

## programs\.reaper\.preferences\.appearance\.trackControlPanels\.tintTrackPanelBackgrounds

Whether track panel backgrounds are tinted\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels.nix)

## programs\.reaper\.preferences\.appearance\.trackControlPanels\.trackGroupingIndicators

Track grouping indicator display mode in Track Control Panel preferences\.

_Type:_
null or one of 1, 2, 0

_Default:_

```nix
null
```

_Example:_

```nix
reaperAppearance.trackControlPanels.trackGroupingIndicators.ribbons
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels.nix)

## programs\.reaper\.preferences\.appearance\.trackControlPanels\.volumeFaderRange\.maximum

Maximum TCP volume fader range in dB\.

_Type:_
null or volume fader maximum between 0 and 60 dB

_Default:_

```nix
null
```

_Example:_

```nix
12
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels.nix)

## programs\.reaper\.preferences\.appearance\.trackControlPanels\.volumeFaderRange\.minimum

Minimum TCP volume fader range in dB\.

_Type:_
null or volume fader minimum between -160 and -6 dB

_Default:_

```nix
null
```

_Example:_

```nix
-72
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels.nix)

## programs\.reaper\.preferences\.appearance\.trackControlPanels\.volumeFaderShape

TCP volume fader shape\. Use `reaperAppearance.trackControlPanels.volumeFaderShape`
for REAPER’s named choices, or a custom shape between `0.25` and `4.0`\.

_Type:_
null or volume fader shape of -1 for REAPER default, or between 0\.25 and 4

_Default:_

```nix
null
```

_Example:_

```nix
reaperAppearance.trackControlPanels.volumeFaderShape.default
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-control-panels.nix)

## programs\.reaper\.preferences\.appearance\.trackMeters\.displayPreFaderLevels

Display pre-fader levels on track meters\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters.nix)

## programs\.reaper\.preferences\.appearance\.trackMeters\.makeObviousThatTrackInputIsClickable

Emphasize that the track input is clickable\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters.nix)

## programs\.reaper\.preferences\.appearance\.trackMeters\.meterDecay

Meter decay in dB per second\.

_Type:_
null or (positive integer, meaning >0)

_Default:_

```nix
null
```

_Example:_

```nix
90
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters.nix)

## programs\.reaper\.preferences\.appearance\.trackMeters\.meterMaximumValue

Maximum meter level in dB\.

_Type:_
null or signed integer

_Default:_

```nix
null
```

_Example:_

```nix
12
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters.nix)

## programs\.reaper\.preferences\.appearance\.trackMeters\.meterMinimumValue

Minimum meter level in dB\. Use a negative integer\.

_Type:_
null or signed integer

_Default:_

```nix
null
```

_Example:_

```nix
-54
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters.nix)

## programs\.reaper\.preferences\.appearance\.trackMeters\.meterUpdateFrequency

Meter update frequency in Hz\.

_Type:_
null or (positive integer, meaning >0)

_Default:_

```nix
null
```

_Example:_

```nix
60
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters.nix)

## programs\.reaper\.preferences\.appearance\.trackMeters\.resetMeterPeakIndicatorsOnPlaySeek

Reset meter peak indicators on play or seek\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters.nix)

## programs\.reaper\.preferences\.appearance\.trackMeters\.scaleGainReductionFromPluginsBy

Meter dB per dB of plug-in gain reduction\.

_Type:_
null or (positive integer, meaning >0)

_Default:_

```nix
null
```

_Example:_

```nix
3
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters.nix)

## programs\.reaper\.preferences\.appearance\.trackMeters\.showMidiOutputActivityOnTrackMeter

Show MIDI output activity on the track meter\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters.nix)

## programs\.reaper\.preferences\.appearance\.trackMeters\.showMidiVelocityOnTrackMeter

Show MIDI velocity on the track meter\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters.nix)

## programs\.reaper\.preferences\.appearance\.trackMeters\.showTrackInputWhenRecArmed

Show the track input when the track is armed for recording\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters.nix)

## programs\.reaper\.preferences\.appearance\.trackMeters\.stickyClipIndicators

Keep clip indicators lit until reset\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/track-meters.nix)

## programs\.reaper\.preferences\.appearance\.verticalSpaceAtBottomOfTrackNumber

Vertical pixel spacing below media items, above the following track\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
4
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.visualTrackSpacerSize

Pixel size of track spacer, applied to track control panels, mixer, and arrange view\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
16
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance](file:///home/max/Projects/reaper-flake/modules/preferences/appearance)

## programs\.reaper\.preferences\.appearance\.zoomScrollOffset\.disableMousewheelVerticalZoomForTracksThatArePinnedInArrangeView

Whether mousewheel vertical zoom is disabled for tracks pinned in arrange view\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset.nix)

## programs\.reaper\.preferences\.appearance\.zoomScrollOffset\.envelopeLaneVerticalZoom

Envelope lane vertical zoom in Zoom/Scroll/Offset menu in Appearance preferences menu\.
Use a normalized percentage where `0.5` is `50%`\. Null default is `50%`\.

_Type:_
null or zoom percentage between 0 and 1000

_Default:_

```nix
null
```

_Example:_

```nix
0.32
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset.nix)

## programs\.reaper\.preferences\.appearance\.zoomScrollOffset\.horizontalZoomCenter

Horizontal zoom center in Zoom/Scroll/Offset menu in Appearance preferences menu\. Null default is `Edit cursor or play cursor (default)`\.

_Type:_
null or one of 2, 1, 0, 3

_Default:_

```nix
null
```

_Example:_

```nix
reaperAppearance.zoomScrollOffset.zoomCenter.horizontal.editCursor
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset.nix)

## programs\.reaper\.preferences\.appearance\.zoomScrollOffset\.limitHorizontalZoomScrollToProjectStart

Whether horizontal zoom and scroll are limited to the project start\. Null default is checked\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset.nix)

## programs\.reaper\.preferences\.appearance\.zoomScrollOffset\.maximumVerticalZoom

Maximum vertical zoom in Zoom/Scroll/Offset menu in Appearance preferences menu\.
Use a normalized percentage where `1.0` is `100%`\. Null default is `100%`\.

_Type:_
null or zoom percentage between 0\.125 and 8

_Default:_

```nix
null
```

_Example:_

```nix
1.25
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset.nix)

## programs\.reaper\.preferences\.appearance\.zoomScrollOffset\.overlappingMediaItems\.arrangeInCreationOrder

Whether overlapping media items are arranged in the order they were created\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset.nix)

## programs\.reaper\.preferences\.appearance\.zoomScrollOffset\.overlappingMediaItems\.drawAsOpaque

Whether vertically offset overlapping media items are drawn as opaque\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset.nix)

## programs\.reaper\.preferences\.appearance\.zoomScrollOffset\.overlappingMediaItems\.offset

Vertical offset for overlapping media items, as a percent of item height\.

_Type:_
null or integer between 0 and 255 (both inclusive)

_Default:_

```nix
null
```

_Example:_

```nix
100
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset.nix)

## programs\.reaper\.preferences\.appearance\.zoomScrollOffset\.verticalScrollStep\.arrangeViewHeight

Vertical scroll step as a percentage of arrange view height, where `0.1` is `10%`\.

_Type:_
null or scroll step percentage between 0\.01 and 1

_Default:_

```nix
null
```

_Example:_

```nix
0.1
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset.nix)

## programs\.reaper\.preferences\.appearance\.zoomScrollOffset\.verticalScrollStep\.trackHeight

Vertical scroll step as a percentage of track height, where `0.5` is `50%`\.

_Type:_
null or scroll step percentage between 0\.01 and 1

_Default:_

```nix
null
```

_Example:_

```nix
0.5
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset.nix)

## programs\.reaper\.preferences\.appearance\.zoomScrollOffset\.verticalScrollStep\.unit

Unit used for vertical scroll step\. Null default is `% of track height`\.

_Type:_
null or ((one of 1, 0) or (one of “arrangeViewHeight”, “trackHeight”) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
reaperAppearance.zoomScrollOffset.verticalScrollStep.units.trackHeight
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset.nix)

## programs\.reaper\.preferences\.appearance\.zoomScrollOffset\.verticalZoomCenter

Vertical zoom center in Zoom/Scroll/Offset menu in Appearance preferences menu\. Null default is `Track at view center`\.

_Type:_
null or one of 2, 1, 0, 3

_Default:_

```nix
null
```

_Example:_

```nix
reaperAppearance.zoomScrollOffset.zoomCenter.vertical.lastSelectedTrack
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/appearance/zoom-scroll-offset.nix)

## programs\.reaper\.preferences\.audio\.autoBypassFxEvenWhenFxConfigurationOpen

When auto-bypass is enabled in project settings or per-plug-in, this allows plug-ins to be auto-bypassed while the plug-in UI is open\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.audio\.autoBypassFxOnRecordArmAffectedTracksWhosePdcExceeds\.enable

Automatically bypass FX above the configured PDC threshold on record-arm-affected tracks\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.audio\.autoBypassFxOnRecordArmAffectedTracksWhosePdcExceeds\.ms

PDC threshold in milliseconds above which plug-ins are auto-bypassed when record-armed, reducing monitoring latency and improving performance\.

_Type:_
null or signed integer or floating point number

_Default:_

```nix
null
```

_Example:_

```nix
5.5
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.audio\.channelNamingMapping\.defaultMetronomeOutput

Sets default output for metronome when project does not override – default is project master outputs\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
3
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.audio\.channelNamingMapping\.inputChannelNameAliasingRemapping\.enable

Enables audio input name aliasing, letting you rename your inputs for easier selection\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.audio\.channelNamingMapping\.outputChannelNameAliasingRemapping\.enable

Enables audio output name aliasing, letting you rename your outputs for easier selection\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.audio\.channelNamingMapping\.showNonStandardStereoChannelPairs

When checked, allows you to treat odd pairs of inputs/outputs as stereo pairs, i\.e\. not just Channels 1/2, but 2/3 as well\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.audio\.closeAudioDeviceWhenInactiveAndReWireDevicesAreOpened

When unchecked and ReWire devices are open, REAPER will not share audio devices\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.audio\.closeAudioDeviceWhenInactiveAndTracksAreRecordArmed

When unchecked and any tracks are record armed, REAPER will not share audio devices\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.audio\.closeAudioDeviceWhenStoppedAndActive

When checked, REAPER will close the audio devices whenever not playing back audio (less responsive)\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.audio\.closeAudioDeviceWhenStoppedAndApplicationIsInactive

When enabled, REAPER will share audio devices with other applications by closing the audio hardware not active\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.audio\.onlyBypassWhileActuallyRecording

PDC auto-bypass only while recording, PDC FX will be active in stop/playback\. This can result in glitches when punch-in recording\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.audio\.stopProcessingAudioWhileWarningOfFailedDiskWrites

If checked, audio processing and output will be bypassed if a disk write error warning occurs (in order to draw attention to the issue)\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.audio\.temporarilyBypassOversamplingOnRecordArmAffectedTrack

Automatically disable oversampling on tracks that are record armed or receive from armed tracks\. Oversampling changes only on playback start/stop\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.audio\.virtualLoopbackAudioHardwareChannel

REAPER can support up to 128 virtual hardware loopback audio channels which can be used to route audio between projects\.

_Type:_
null or integer between 0 and 128 (both inclusive)

_Default:_

```nix
null
```

_Example:_

```nix
4
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.audio\.warnWhenEnabledMidiDevicesAreNotPresent

Warn about MIDI devices that are enabled but could not be found\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.audio\.warnWhenUnableToOpenAudioDevices

Warn about audio devices that could not be opened\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.audio\.warnWhenUnableToOpenMidiDevices

Warn about MIDI devices that could not be opened\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/audio](file:///home/max/Projects/reaper-flake/modules/preferences/audio)

## programs\.reaper\.preferences\.controlOscWeb\.closeControlSurfaceDevicesWhenRendering

Close control surface devices when rendering\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.closeControlSurfaceDevicesWhenStoppedAndNotActiveApplication

Close control surface devices when stopped and REAPER is not the active application\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaceDisplayUpdateFrequency

Control surface display update frequency in Hz (REAPER defaults to 15 Hz)\.

_Type:_
null or (positive integer, meaning >0)

_Default:_

```nix
null
```

_Example:_

```nix
15
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces

Ordered control surfaces, OSC devices, and web browser interfaces\. `null` preserves REAPER’s current list; a list replaces it\.

_Type:_
null or (list of (submodule))

_Default:_

```nix
null
```

_Example:_

```nix
[
  {
    mode = "mackieControlUniversal";
    midiInput = 0;
    midiOutput = 0;
  }
  {
    mode = "webBrowserInterface";
    runWebServerOnPort.port = 8080;
  }
]

```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.allowBindingMessagesToReaperActionsAndFxLearn

Allow binding OSC messages to REAPER actions and FX learn\.

_Type:_
boolean

_Default:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.defaultInterface

Default web browser interface page, from user pages or REAPER’s built-in pages\.

_Type:_
string

_Default:_

```nix
"index.html"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.deviceIp

OSC device IP address or hostname\.

_Type:_
string

_Default:_

```nix
"0.0.0.0"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.deviceName

OSC device name\.

_Type:_
string

_Default:_

```nix
""
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.devicePort

OSC device port\.

_Type:_
unsigned integer, meaning >=0

_Default:_

```nix
9000
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.faderCount

HUI fader count; usually `8`, but it may be larger for multichannel HUI devices\.

_Type:_
positive integer, meaning >0

_Default:_

```nix
8
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.ignoreFaderMovesWhenFaderIsNotBeingTouched

Ignore fader moves when the fader is not being touched\.

_Type:_
boolean

_Default:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.ignoreGlobalBankOffsetsAlwaysMapToTracksSpecified

Ignore global bank offsets and always map to the tracks specified by the surface offset\.

_Type:_
boolean

_Default:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.localListenPort

OSC local listen port\.

_Type:_
unsigned integer, meaning >=0

_Default:_

```nix
8000
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.mapF1F8ToGoToMarkers

Map F1-F8 to go to markers\.

_Type:_
boolean

_Default:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.midiInput

Zero-based native MIDI input device index, or `-1` for none\.

_Type:_
signed integer

_Default:_

```nix
-1
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.midiOutput

Zero-based native MIDI output device index, or `-1` for none\.

_Type:_
signed integer

_Default:_

```nix
-1
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.mode

Control surface mode\.

_Type:_
one of “behringerBcf2000UsingPreset1”, “console1MkIII”, “frontierAlphaTrack”, “frontierTranzport”, “huiPartial”, “mackieControlExtender”, “mackieControlUniversal”, “oscOpenSoundControl”, “preSonusFaderPort”, “preSonusFaderPortV2_2018”, “webBrowserInterface”, “yamaha01x”

_Example:_

```nix
"mackieControlUniversal"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.oscMode

OSC network mode\.

_Type:_
one of “configureDeviceIpAndLocalPort”, “deviceIpPort”, “deviceIpPortSendOnly”, “disabled”, “localPort”, “localPortReceiveOnly”

_Default:_

```nix
"disabled"
```

_Example:_

```nix
"configureDeviceIpAndLocalPort"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.outgoingMaxPacketSize

Outgoing OSC maximum packet size\.

_Type:_
positive integer, meaning >0

_Default:_

```nix
1024
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.patternConfig

OSC pattern config\. An empty string selects REAPER’s Default pattern config\.

_Type:_
string

_Default:_

```nix
""
```

_Example:_

```nix
"Default.ReaperOSC"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.runWebServerOnPort\.enable

Run the web browser interface server\.

_Type:_
boolean

_Default:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.runWebServerOnPort\.port

Web browser interface server port\.

_Type:_
unsigned integer, meaning >=0

_Default:_

```nix
8080
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.sizeTweak

Size tweak\. REAPER recommends leaving this at `9` unless the surface requires another value\.

_Type:_
positive integer, meaning >0

_Default:_

```nix
9
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.surfaceOffsetTracks

Surface offset (tracks)\. When unset, REAPER’s mode default is used: `1` for HUI and `0` for the other applicable modes\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.useRcReaperFm\.enable

Publish the web browser interface through rc\.reaper\.fm\.

_Type:_
boolean

_Default:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.useRcReaperFm\.id

rc\.reaper\.fm interface ID\.

_Type:_
string

_Default:_

```nix
""
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.usernamePassword

Web browser interface username and password in REAPER’s `username:password` format; blank disables authentication\.

_Type:_
string

_Default:_

```nix
""
```

_Example:_

```nix
"user:password"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.controlSurfaces\.\*\.waitBetweenPacketsMilliseconds

Milliseconds to wait between outgoing OSC packets\.

_Type:_
unsigned integer, meaning >=0

_Default:_

```nix
10
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.controlOscWeb\.warnWhenErrorsOpeningSurfaceMidiDevices

Warn when errors occur while opening surface MIDI devices\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/control-osc-web\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/control-osc-web.nix)

## programs\.reaper\.preferences\.editingBehavior\.allowDualTrimOnlyIfBothItemsAreSelected

Media item edges between adjacent items can trim both items at once\. This behavior can be restricted so both items are edited only if both are selected\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.automaticallyDeleteEmptyTracksCreatedByDraggingItemsBelowTheLastTrackAndBack

Tracks that are automatically created when dragging media into empty space below the last track can be automatically deleted if not used\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.automaticallySelectRegionsMarkersWhenNavigatingViaActionOrJumpToTimeDialog

Actions like ‘go to next marker’ or jumping via Jump To Time dialog can automatically select the region/markers that is navigated to\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.automaticallyZoomToTimeSelectionWhenRunningSampleEditActions

Actions like ‘Sample edits: Set sample values to zero’ can automatically zoom in, to enable sample editing with the mouse if needed\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.clearExistingMediaItemEnvelopeSelectionWhenCreatingRazorEditArea

When creating a razor edit area, existing media item and envelope selection can be cleared, or preserved\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.clearLoopPointsOnClickInRuler

Loop points are cleared using the escape key, or optionally by single-clicking in the ruler/timeline area\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.clearTimeSelectionWhenEditCursorMovesOnClickInArrangeView

The time selection is cleared using the escape key, or optionally whenever a mouse click in the arrange view moves the edit cursor\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.crossfadesStayTogetherDuringFadeEditsWhenTrimContentBehindMediaItemsIsEnabled

When auto-crossfades (toolbar button) are disabled, normally editing a crossfade will cause the fade-in and fade-out to separate\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.draggingTheSourceStartOffsetOfTheActiveTakeAdjustsTheOffsetForAllTakes

When using mouse modifiers like ‘move item contents’, the edit can be applied to only the take being edited, or to all takes in the same media item\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.ifNoItemsAreSelectedSomeSplitTrimDeleteActionsAffectAllItemsAtTheEditCursor

Actions to split, trim, or delete media items can affect all media items that intersect the edit cursor, if no media items are selected\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.linkLoopPointsToTimeSelection

Time selection and loop points can be linked, or unlinked so that they can be set or cleared independently\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.avoid\.settingItemsOnNonPlayingLanesVisible

By default MIDI items on non-playing track fixed lanes can be visible, or only those on lanes that are playing back\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.avoid\.settingItemsOnOtherTracksEditable

By default all displaying MIDI items can be editable, or only those on the same track\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.behaviorForOpenItemsInBuiltInMidiEditor

Set the default behavior when double-clicking a MIDI media item\.

_Type:_
null or ((one of “openAllMidiInTheProject”, “openAllMidiOnTheSameTrack”, “openAllSelectedMidiItems”, “openTheClickedMidiItemOnly”) or (one of 4, 16, 0, 20) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
reaperEditingBehavior.openItemsInBuiltInMidiEditor.openAllMidiOnTheSameTrack
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.defaultNoteColorMap

Colormap image to use for drawing notes in the MIDI editor\. If no colormap is specified here, the colormap in the current color theme will be used\.

_Type:_
null or string

_Default:_

```nix
null
```

_Example:_

```nix
"/home/user/Documents/colormap"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.defaultShapeForCcSegment\.reduceCcEventsWhenDrawing

Automatically reduce events when drawing, if the segment shape is square or linear\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.defaultShapeForCcSegment\.shape

When adding a new segment to a CC lane, use this segment shape\.

_Type:_
null or ((one of “bezier”, “fastEnd”, “fastStart”, “linear”, “slowStartEnd”, “square”) or (one of 5, 4, 3, 1, 2, 0) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
reaperEditingBehavior.segmentShape.square
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.displayEmptySpaceAtTopBottomOfCcLanes

Add some empty space at the top and bottom of CC lanes, to make it easier to edit values close to the minimum/maximum value\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.doubleClickOutsideTheBoundsOfAnyMediaItemToExtendTheNearestMedia

When displaying multiple media items at once, choose how to switch the active media item with the MIDI editor\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.editableSecondaryItems

MIDI notes/CC in secondary editable media items can be drawn more or less faintly (0\.0625-1, default is 0\.75)\.

_Type:_
null or MIDI item opacity between 0\.0625 and 1

_Default:_

```nix
null
```

_Example:_

```nix
0.75
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.eventsPerQuarterNoteWhenDrawingCcLanes\.value

Set the midi event density when drawing in CC lanes with the mouse\.

_Type:_
null or (positive integer, meaning >0)

_Default:_

```nix
null
```

_Example:_

```nix
32
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.eventsPerQuarterNoteWhenDrawingCcLanes\.zoomDependent

CC event drawing density will be greater when the view is zoomed in, and lower when zoomed out\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.flashMidiEditorKeysOnTrackInput

Show a brief color flash on the MIDI editor keyboard when the track receives MIDI note-on input\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.horizontalGridLinesInCcLanes

Show horizontal grid lines in CC lanes in MIDI editor, height permitting\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.makeAllMidiItemsEditableByDefaultIfTheyAreVisibleInTheEditor

This option has no description\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.oneMidiEditorPer

By default, double-clicking a MIDI media item in the arrange view will open the MIDI editor, or change the active MIDI item in the editor\.
If you prefer to use a separate MIDI editor for each MIDI media item, or for each track, change the settings on this page\.
Once the MIDI editor is open, you can use the MIDI editor track list (MIDI editor Contents menu/Track list) to choose which tracks or items to display or edit\.
Within a single MIDI editor, only one media item can be active, meaning that it can receive drawn or copy/pasted notes and CC data\.
MIDI from other media items may be faintly visible, and optionally editable\. Use the MIDI editor track list or media item lane to control which items are visible and editable\.
You can switch the active MIDI media item by double-clicking within the bounds of a secondary media item, or by using the MIDI editor contents menu, the MIDI editor track list, or the MIDI editor media item lane\.

_Type:_
null or ((one of “midiItem”, “project”, “track”) or (one of 0, 1, 2) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
reaperEditingBehavior.midiEditorPer.track
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.opacityOfInactiveSecondaryItem

MIDI notes/CC in inactive media items can be drawn more or less faintly (0\.0625-1, default is 0\.25)\.

_Type:_
null or MIDI item opacity between 0\.0625 and 1

_Default:_

```nix
null
```

_Example:_

```nix
0.25
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.preventMouseEditsOfSingleCcEventsFromMovingPastOtherEvents

When editing a single CC event with the mouse, the edit can be constrained to the space between adjacent CC events\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.whenUsingOneMidiEditorPerProject\.activeMidiItemFollowsSelectionChangesInArrangeView\.enable

The active MIDI item in the MIDI editor can follow the media item or track selection in the arrange view, or neither\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.whenUsingOneMidiEditorPerProject\.activeMidiItemFollowsSelectionChangesInArrangeView\.type

The active MIDI item in the MIDI editor can follow the media item or track selection in the arrange view, or neither\.

_Type:_
null or ((one of “mediaItem”, “track”) or (one of 0, 1) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
reaperEditingBehavior.arrangeSelection.track
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.whenUsingOneMidiEditorPerProject\.closeEditorWhenTheActiveItemIsDeletedInTheArrangeView

When displaying multiple MIDI media items in a single editor, the editor can be set to remain open if the active media item is deleted\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.whenUsingOneMidiEditorPerProject\.selectionIsLinkedToEditability

Media item selection in the arrange view can determine whether a MIDI item is editable in the MIDI editor\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.midiEditor\.whenUsingOneMidiEditorPerProject\.selectionIsLinkedToVisibility

Media item selection in the arrange view can determine whether a MIDI item is visible in the MIDI editor\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/midi-editor.nix)

## programs\.reaper\.preferences\.editingBehavior\.minimumTimeSelectionLoopRazorEditLength

Contrain the mouse-edited time selection, loop, and razor edit length to a minimum pixel size\.

_Type:_
null or signed integer

_Default:_

```nix
null
```

_Example:_

```nix
15
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.mouseModifiers\.contexts

Raw REAPER mouse modifier bindings by `reaper-mouse.ini` context and modifier key\.

_Type:_
attribute set of attribute set of (string or (submodule))

_Default:_

```nix
{ }
```

_Example:_

```nix
{
  MM_CTX_ARRANGE_MMOUSE = {
    mm_0 = {
      action = 2;
      mode = "m";
    };
    mm_1 = "7 m";
  };
}
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/mouse-modifiers\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/mouse-modifiers.nix)

## programs\.reaper\.preferences\.editingBehavior\.mouseModifiers\.importedContexts

Raw mouse modifier contexts whose REAPER factory defaults have been imported\.

_Type:_
list of string

_Default:_

```nix
[ ]
```

_Example:_

```nix
[
  "MM_CTX_ARRANGE_MMOUSE"
  "MM_CTX_MIDI_NOTE_CLK"
]
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior/mouse-modifiers\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior/mouse-modifiers.nix)

## programs\.reaper\.preferences\.editingBehavior\.moveEditCursorOn\.clickingFixedLaneCompArea

The edit cursor (where playback will begin) moves to start of the fixed lane comp area when you click the area\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.moveEditCursorOn\.pastingInsertingMedia

The edit cursor (where playback will begin) moves to the mouse when pasting or inserting media items\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.moveEditCursorOn\.razorEditChange

The edit cursor (where playback will begin) moves to the start of the razor edit when you create the razor editor move it without contents\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.moveEditCursorOn\.timeSelectionChange

The edit cursor (where playback will begin) moves to the start of the time selection when you change the time selection\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.moveEditCursorToEndOfRecordedItemsOnRecordStop

The edit cursor (where playback will begin) moves to the end of newly recorded items when recording stops\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.normalizeActionsAffectAllTakesWithinAMediaItem

Actions to normalize media items affect only the active take by default, but can affect all takes within the media item\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.stretchingRazorEditAreaAddsStretchMarkersToAudioItems

When stretching a razor edit area edge that falls within an audio media item, either stretch markers can be added, or the item can be split\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.takeMarkerRankingLevels

Take markers can be up-ranked or down-ranked\. The maximum number of ranking levels is set here\.

_Type:_
null or ((one of “fiveUpOneDown”, “fiveUpZeroDown”, “fourUpOneDown”, “fourUpZeroDown”, “oneUpOneDown”, “oneUpZeroDown”, “threeUpOneDown”, “threeUpZeroDown”, “twoUpOneDown”, “twoUpZeroDown”) or (one of 21, 5, 20, 4, 17, 1, 19, 3, 18, 2) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
reaperEditingBehavior.takeMarkerRankingLevels.threeUpOneDown
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.transientDetection\.settings\.displayThresholdInMediaItemsWhileThisWindowIsOpen

Display the transient-detection threshold in media items while the transient settings window is open\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.transientDetection\.settings\.mediaItemSelectionFollowsTabToTransition

Make media item selection follow tab-to-transient navigation\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.transientDetection\.settings\.moveByAtLeast1PixelWhenNavigatingByTransient

Move by at least one pixel when navigating between transients\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.transientDetection\.settings\.sensitivity

Sensitivity used by tab-to-transient and dynamic split, from 0 to 1\.

_Type:_
null or percentage between 0 and 1

_Default:_

```nix
null
```

_Example:_

```nix
0.5
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.transientDetection\.settings\.threshold

Threshold used by tab-to-transient and dynamic split, in dB\.

_Type:_
null or signed integer or floating point number

_Default:_

```nix
null
```

_Example:_

```nix
-24.0
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.transientDetection\.settings\.useZeroCrossing

Move detected transients to the nearest zero crossing\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.transientDetection\.tabThroughMidiNotes

Tab-to-transient can ignore MIDI items, or consider MIDI notes as transients\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.transientDetection\.treatMediaItemEdgesAsTransient

Tab-to-transient can tab past media items edges, or consider media item edges as transients\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.editingBehavior\.upDownCycleActionsSkipNoRanking

Actions to up-rank, down-rank, or cycle through rankings can either include or skip setting the take to have no ranking\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/editing-behavior](file:///home/max/Projects/reaper-flake/modules/preferences/editing-behavior)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.allowKeyboardCommandsEvenWhenMouseEditing

Whether keyboard commands are allowed even when mouse-editing\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.allowMacosDarkMode

Allow 10\.14+ dark mode if enabled\. On Darwin, writes the inverted
NSRequiresAquaSystemAppearance preference for both com\.cockos\.reaper
(CLI/base app) and com\.cockos\.reaper\.reaper-flake (managed app)\.
Requires REAPER to restart and optimized/Metal drawing to be enabled;
does not change displayUpdates\. Null leaves both domains untouched,
including any previously managed value\. Has no effect on other systems\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.allowRetinaDrawing

Allow retina drawing of user interfaces\. Only affects macOS\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.allowSnapGridRoutingWindowsToStayOpen

Whether snap/grid/routing windows are allowed to stay open\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.autoHideDockWhenFullscreen

Auto-hide dock when in fullscreen mode\. Only affects macOS\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.cpuAffinity\.enable

Whether REAPER is restricted to the configured CPU indexes\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.cpuAffinity\.cpuIndexes

CPU indexes REAPER may use\. REAPER supports indexes 0 through 31 in
this setting\.

_Type:_
null or (list of integer between 0 and 31 (both inclusive))

_Default:_

```nix
null
```

_Example:_

```nix
[
  0
  2
  4
  6
]
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.cpuAffinity\.preventOsRelocatingWorkerThreads

Whether REAPER prevents the OS from relocating worker threads between
CPUs\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.customSplashScreenImage

Custom splash screen image path for REAPER startup\.

_Type:_
null or string

_Default:_

```nix
null
```

_Example:_

```nix
"/home/user/Pictures/reaper-splash.png"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.dialogWindowScaling

Dialog window scaling on macOS\. Named constants are available from reaperGeneral\.dialogWindowScaling\.

_Type:_
null or ((one of “default”, “extraLarge”, “larger”, “small”) or (one of 0, 512, 256, 768) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
"default"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.displayUpdates

Display updates on macOS\. Named constants are available from reaperGeneral\.displayUpdates\.

_Type:_
null or ((one of “automatic”, “disableOptimizedDrawing”, “forceClassicDrawing”) or (one of 0, -1, 1) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
"automatic"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.fontSizeAdjustment

Font size adjustment for theme, arrange view, and ruler text\.

_Type:_
null or signed integer or floating point number

_Default:_

```nix
null
```

_Example:_

```nix
1.0
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.mainWindowFullscreenButtonUsesReaperNativeFullscreen

Main window fullscreen button activates REAPER-native fullscreen\. Only affects macOS\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.modalWindowPositioning

Modal window positioning behavior\. Named values are available from
`reaperGeneral.modalWindowPositioning`\.

_Type:_
null or one of 1, 2, 0, 3

_Default:_

```nix
null
```

_Example:_

```nix
reaperGeneral.modalWindowPositioning.centerOnCurrentScreen
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.processWorkingSet\.enable

Whether REAPER sets a process working-set size\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.processWorkingSet\.maximum

Maximum process working-set size passed to REAPER\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
0
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.processWorkingSet\.minimum

Minimum process working-set size passed to REAPER\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
0
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.roundedMacosButtons

Rounded macOS buttons\. Only affects macOS\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.throttleMouseEvents\.move

Throttle mouse-events: Move\. Only affects macOS\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.throttleMouseEvents\.swipe

Throttle mouse-events: Swipe\. Only affects macOS\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.throttleMouseEvents\.wheel

Throttle mouse-events: Wheel\. Only affects macOS\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.uiScale

Scale UI elements of track/mixer panels, transport, etc\. The REAPER
checkbox is enabled when this is set\. Null leaves the setting unmanaged;
an absent `uiscale` key is read by REAPER as unchecked\.

_Type:_
null or UI scale between 0\.3 and 3

_Default:_

```nix
null
```

_Example:_

```nix
1.25
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.useLargeNonToolWindowFrames

Whether REAPER uses large, non-tool window frames for windows\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.advancedUiSystemTweaks\.useLargerListViewMarginsOnBigSur

Use larger listview margins on Big Sur\. Only affects macOS\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.filenameAutoIncrement\.ensureAutoIncrementedFilenamesHaveHigherNumberThanSimilarNamedFiles

Whether auto-incremented filenames must have a higher number than all similarly named files\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.filenameAutoIncrement\.suffix

Auto-increment filename suffix used by rendering/conversion filename collision handling\.

_Type:_
null or string

_Default:_

```nix
null
```

_Example:_

```nix
"-001"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.filenameAutoIncrement\.treatUnderscoreAndDashAsInterchangeable

Whether `_` and `-` are treated as interchangeable when auto-incrementing filenames\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.allowSpaceKeyForNavigationInWindows

Whether the space key can be used for navigation in REAPER windows\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.commitChangesToEditFieldsAfterOneSecond

Whether REAPER commits changes to supported edit fields after one second without typing\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.momentaryKeyboardSectionOverrideTimeoutMilliseconds

Timeout for momentary keyboard-section overrides, in milliseconds\.

_Type:_
null or (positive integer, meaning >0)

_Default:_

```nix
null
```

_Example:_

```nix
1000
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.multitouch\.ignoreNewGestureAfterGestureMilliseconds

Milliseconds to ignore a new gesture after a multitouch gesture\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
150
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.multitouch\.ignoreScrollAfterGestureMilliseconds

Milliseconds to ignore scrolling after a multitouch gesture\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
150
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.multitouch\.reverseHorizontalScroll

Whether horizontal scrolling is reversed\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.multitouch\.reverseVerticalScroll

Whether vertical scrolling is reversed\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.multitouch\.rotate\.enable

Whether multitouch rotate gestures are enabled\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.multitouch\.rotate\.gearing

Gearing multiplier for multitouch rotate gestures\.

_Type:_
null or signed integer or floating point number

_Default:_

```nix
null
```

_Example:_

```nix
1.0
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.multitouch\.rotate\.reverse

Whether multitouch rotate direction is reversed\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.multitouch\.rotate\.suppressInertia

Whether inertia is suppressed for multitouch rotate gestures\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.multitouch\.swipe\.enable

Whether multitouch swipe gestures are enabled\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.multitouch\.swipe\.gearing

Gearing multiplier for multitouch swipe gestures\.

_Type:_
null or signed integer or floating point number

_Default:_

```nix
null
```

_Example:_

```nix
1.0
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.multitouch\.swipe\.reverse

Whether multitouch swipe direction is reversed\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.multitouch\.swipe\.suppressInertia

Whether inertia is suppressed for multitouch swipe gestures\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.multitouch\.zoom\.enable

Whether multitouch zoom gestures are enabled\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.multitouch\.zoom\.gearing

Gearing multiplier for multitouch zoom gestures\.

_Type:_
null or signed integer or floating point number

_Default:_

```nix
null
```

_Example:_

```nix
1.0
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.multitouch\.zoom\.reverse

Whether multitouch zoom direction is reversed\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.multitouch\.zoom\.suppressInertia

Whether inertia is suppressed for multitouch zoom gestures\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.preventAltKeyFocusingMainMenu

Whether pressing Alt is prevented from focusing REAPER’s main menu\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.sendSpaceKeyFromPluginTextFieldsToMainWindow

Whether pressing space in a plug-in text field is sent to REAPER’s main window\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.keyboardMultitouch\.useAlternateKeyboardSectionWhenRecording

Whether REAPER uses the alternate keyboard section while recording\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/keyboard-multitouch.nix)

## programs\.reaper\.preferences\.general\.languagePack

REAPER language pack setting\. Use an empty string for REAPER’s default language\.

_Type:_
null or string

_Default:_

```nix
null
```

_Example:_

```nix
""
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.paths\.defaultProjectSavePath

Default path for saving new projects\.

_Type:_
null or string

_Default:_

```nix
null
```

_Example:_

```nix
"/home/user/Projects/REAPER"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/paths\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/paths.nix)

## programs\.reaper\.preferences\.general\.paths\.defaultRecordingPath

Default recording path when the project is unsaved and no recording path is configured\.

_Type:_
null or string

_Default:_

```nix
null
```

_Example:_

```nix
"/home/user/Music/Recordings"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/paths\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/paths.nix)

## programs\.reaper\.preferences\.general\.paths\.defaultRenderPath

Default render path\. A relative path is resolved relative to the current project\.

_Type:_
null or string

_Default:_

```nix
null
```

_Example:_

```nix
"Renders"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/paths\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/paths.nix)

## programs\.reaper\.preferences\.general\.paths\.doNotCopyOrMoveMediaFromTheFollowingPaths

List of paths that will not have media copied or moved from (on import if configured, or save-as with copy)\. Useful for sample libraries, etc\.

_Type:_
null or (list of string)

_Default:_

```nix
null
```

_Example:_

```nix
[
  "/home/user/Downloads/samplepack"
  "/mnt/samples"
]
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/paths\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/paths.nix)

## programs\.reaper\.preferences\.general\.paths\.peakCache\.alternatePath

Alternate path in which REAPER stores peak-cache files\.

_Type:_
null or string

_Default:_

```nix
null
```

_Example:_

```nix
"/home/user/.cache/reaper-peaks"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/paths\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/paths.nix)

## programs\.reaper\.preferences\.general\.paths\.peakCache\.storeAllInAlternatePath

Whether all `.reapeaks` peak-cache files are stored in the alternate path\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/paths\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/paths.nix)

## programs\.reaper\.preferences\.general\.paths\.peakCache\.useAlternatePathForPaths

Paths for which REAPER uses the alternate peak-cache path, in REAPER’s native list format\.

_Type:_
null or string

_Default:_

```nix
null
```

_Example:_

```nix
"/mnt/samples"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/paths\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/paths.nix)

## programs\.reaper\.preferences\.general\.preventOsScreensaverWhenAudioActiveOrRendering

Whether REAPER prevents OS screensaver/screen blanking when audio is active or when rendering\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.recentProjectList\.addLoadedProjects

Whether loading projects adds them to the recent project list\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.recentProjectList\.addSaveCopyProjects

Whether using Save copy of project adds that project to the recent project list\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.recentProjectList\.display

File/path display mode for the recent project list\. Named values are
available from `reaperGeneral.recentProjectListDisplay`\.

_Type:_
null or ((one of 11, 3, 1) or (one of “fileName”, “fileNameAndFullPath”, “fullPath”) convertible to it)

_Default:_

```nix
null
```

_Example:_

```nix
reaperGeneral.recentProjectListDisplay.fullPath
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.recentProjectList\.displayProjectTitle

Whether recent projects display the project title from Project Settings / Notes\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.recentProjectList\.maximumProjects

Maximum projects in REAPER’s recent project list\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
50
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.recentProjectList\.removeOldProjectWhenSavingNewVersion

Whether using Save new version of project removes the old project from the recent project list\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.startupSettings\.automaticallyCheckForNewVersions

Whether REAPER checks for new versions on startup\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.startupSettings\.checkForMultipleInstancesWhenLaunching

Whether REAPER checks for multiple instances when launching\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.startupSettings\.checkForMultipleInstancesWhenLaunchingWithProjectMedia

Whether the multiple-instance check applies when launching with project or media files\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.startupSettings\.createNewProjectTabWhenOpeningMedia

Whether media opened from the file browser creates a new project tab\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.startupSettings\.openProjectOnStartup

The project(s) to open on startup\. Default null value is reaperGeneral\.lastProjectTabs\.

_Type:_
null or one of 16, 0, 19, 18, 20

_Default:_

```nix
null
```

_Example:_

```nix
reaperGeneral.openProjectOnStartup.newProjectIgnoreDefaultTemplate
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.startupSettings\.showSplashScreenOnStartup

Displays the splash screen and REAPER logo when the application starts\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.startupSettings\.skipAnimation

Skips the REAPER logo animation and potentially slightly reduces startup time\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.undo\.allowLoadingHistory

Whether REAPER is allowed to load saved undo history\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/undo\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/undo.nix)

## programs\.reaper\.preferences\.general\.undo\.includeSelection\.cursorPosition

Whether cursor-position changes create undo points\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/undo\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/undo.nix)

## programs\.reaper\.preferences\.general\.undo\.includeSelection\.envelopePoint

Whether envelope-point selections create undo points\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/undo\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/undo.nix)

## programs\.reaper\.preferences\.general\.undo\.includeSelection\.item

Whether item selections create undo points\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/undo\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/undo.nix)

## programs\.reaper\.preferences\.general\.undo\.includeSelection\.midiEvents

Whether midi event changes create undo points\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/undo\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/undo.nix)

## programs\.reaper\.preferences\.general\.undo\.includeSelection\.time

Whether time-selection changes create undo points\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/undo\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/undo.nix)

## programs\.reaper\.preferences\.general\.undo\.includeSelection\.track

Whether track selections create undo points\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/undo\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/undo.nix)

## programs\.reaper\.preferences\.general\.undo\.keepNewestStateWhenApproachingMemoryLimit

Whether REAPER keeps the newest undo state when the undo memory limit is approached\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/undo\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/undo.nix)

## programs\.reaper\.preferences\.general\.undo\.maximumUndoMemory

Maxmimum undo memory (default: 256 MB)\. Enter 0 to disable the Undo function as well as the prompt to save modified projects on close\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
256
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/undo\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/undo.nix)

## programs\.reaper\.preferences\.general\.undo\.saveHistoryWithProjectFiles

Whether REAPER saves undo history with project files in `.rpp-undo` files\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/undo\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/undo.nix)

## programs\.reaper\.preferences\.general\.undo\.showLastUndoPointInMenuBar

Show the last user action in REAPER’s menu bar\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/undo\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/undo.nix)

## programs\.reaper\.preferences\.general\.undo\.storeMultipleRedoPathsWhenPossible

Whether REAPER stores multiple redo paths when possible\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general/undo\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/general/undo.nix)

## programs\.reaper\.preferences\.general\.unloadProjectsInBackgroundWhenQuitting

Whether projects are unloaded in the background when quitting REAPER\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.general\.warnWhenMemoryUseReachesMegabytes

Warn when REAPER’s memory use reaches this many megabytes\. Use 0 to never warn\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
1800
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/general](file:///home/max/Projects/reaper-flake/modules/preferences/general)

## programs\.reaper\.preferences\.media\.allowVideosToGoOfflineSlow

Allow videos to go offline (slow)\. This also affects certain items decoded
by VLC/FFmpeg and still images\. Bringing these items back online can be
slow\. Only takes effect when “Set media items offline when application is
not active” is enabled; REAPER retains this setting when that is disabled\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/media](file:///home/max/Projects/reaper-flake/modules/preferences/media)

## programs\.reaper\.preferences\.media\.duplicateTakeFxWhenSplittingItemsIncludingSplitsCausedByRecordingNewTakes

Duplicate take FX when splitting items (including splits caused by
recording new takes)\. New split items receive copies of the take FX,
which can increase memory usage\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/media](file:///home/max/Projects/reaper-flake/modules/preferences/media)

## programs\.reaper\.preferences\.media\.promptToConfirmFilenameOnOpenCopyInEditor

Prompt to confirm filename on “open copy in editor”\. When disabled,
REAPER uses the default filename without prompting\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/media](file:///home/max/Projects/reaper-flake/modules/preferences/media)

## programs\.reaper\.preferences\.media\.setMediaItemsOfflineWhenApplicationIsNotActive

Set media items offline when application is not active, allowing other
programs to access or modify their media files\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/media](file:///home/max/Projects/reaper-flake/modules/preferences/media)

## programs\.reaper\.preferences\.media\.tailLengthWhenUsingApplyFxToItems

Tail length when using Apply FX to items, in whole milliseconds\.
Adds time after the item for effects such as reverb and delay\.
Zero disables the extra tail\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
1000
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/media](file:///home/max/Projects/reaper-flake/modules/preferences/media)

## programs\.reaper\.preferences\.media\.takeFxTailLength

Take FX tail length, in whole milliseconds\. Adds time after the item
for per-item/take FX in the batch converter and render/apply FX actions\.
Zero disables the extra tail\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
2000
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/media](file:///home/max/Projects/reaper-flake/modules/preferences/media)

## programs\.reaper\.preferences\.plugIns\.ara\.enable

Enable ARA for supported plug-ins after restarting REAPER\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/ara\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/ara.nix)

## programs\.reaper\.preferences\.plugIns\.ara\.poolEdits

Pool ARA edits for copies of the same source media by default\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/ara\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/ara.nix)

## programs\.reaper\.preferences\.plugIns\.autoDockNewFxChainWindows

Auto-dock new FX chain windows\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.autoFloatUiForFxCreatedViaFxBrowser

Auto-float UI for FX created via FX browser\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.autoFloatUiForFxCreatedViaRightClickMenu

Auto-float UI for FX created via right-click menu\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.autoOpenFxBrowserWhenOpeningEmptyFxChain\.enable

Auto-open FX browser when opening empty FX chain\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.autoOpenFxBrowserWhenOpeningEmptyFxChain\.hideChainUntilAdded

Hide chain until added\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.autoOpenUiAfterDragDropEntireFxChain

Auto-open UI after drag/drop entire FX chain\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.automaticallyForegroundFloatingWindowIfOpenWhenSelectingFx

Automatically foreground floating window, if open, when selecting FX in
the FX chain\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.automaticallyResizeFxWindow\.down

Automatically resize FX window down\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.automaticallyResizeFxWindow\.up

Automatically resize FX window up\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.clap\.enableNixPaths

Whether to append CLAP directories from the per-user, user, and system
Nix profiles\.

_Type:_
boolean

_Default:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap.nix)

## programs\.reaper\.preferences\.plugIns\.clap\.enableUserPaths

Whether to append the platform-specific CLAP paths (/Library/Audio/Plug-Ins/CLAP and ~/Library/Audio/Plug-Ins/CLAP on macOS), including %CLAP_PATH%\.

_Type:_
boolean

_Default:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap.nix)

## programs\.reaper\.preferences\.plugIns\.clap\.mutable

Whether to merge the computed search paths with the existing on-disk
value instead of replacing it\. When true, paths added via REAPER’s UI
are preserved across activations\. When false, the INI key is
overwritten on every activation\. Only supported for list-valued
preferences\.

_Type:_
boolean

_Default:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap.nix)

## programs\.reaper\.preferences\.plugIns\.clap\.searchPaths

Additional CLAP search paths written to `[reaper].clap_path_macos-<arch>`
on macOS or `[reaper].clap_path_linux-<arch>` on Linux\.
This key is always managed, but by default `mutable` is true,
meaning paths added via REAPER’s UI are preserved across
activations by merging them with the computed list\.

_Type:_
list of string

_Default:_

```nix
[ ]
```

_Example:_

```nix
[
  "~/.clap"
]
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap.nix)

## programs\.reaper\.preferences\.plugIns\.compatibility\.automationRateMs

Automation interpolation interval in milliseconds (0 for once per buffer block)\.

_Type:_
null or signed integer or floating point number

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/Compatibility\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/Compatibility.nix)

## programs\.reaper\.preferences\.plugIns\.compatibility\.disableSavingFullPluginState

Disable saving full plug-in state (may prevent exact project recall)\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/Compatibility\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/Compatibility.nix)

## programs\.reaper\.preferences\.plugIns\.compatibility\.preZeroOutputBuffers

Pre-zero plug-in output buffers\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/Compatibility\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/Compatibility.nix)

## programs\.reaper\.preferences\.plugIns\.compatibility\.reduceDenormalization

Reduce denormalization from plug-ins\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/Compatibility\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/Compatibility.nix)

## programs\.reaper\.preferences\.plugIns\.doNotCreateUndoPointsWhenClosingFxWindows

Do not create undo points when closing FX windows\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.extensions\.enabled

Whether REAPER loads each extension, keyed by the filename shown on
the Extensions page\. Changes take effect on restart\. Unlisted files
retain their settings\. Install extensions separately with
`programs.reaper.extensions`\.

_Type:_
attribute set of boolean

_Default:_

```nix
{ }
```

_Example:_

```nix
{
  "reaper_imgui-x86_64.so" = true;
}
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/extensions\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/extensions.nix)

## programs\.reaper\.preferences\.plugIns\.floatingFxPositioning

Positioning mode for floating FX windows\.

_Type:_
null or one of “cascade”, “automatic”, “modalDefault”

_Default:_

```nix
null
```

_Example:_

```nix
"cascade"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.fxChainPositioning

Positioning mode for FX chain windows\.

_Type:_
null or one of “cascade”, “automatic”, “modalDefault”

_Default:_

```nix
null
```

_Example:_

```nix
"cascade"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.lv2\.enableNixPaths

Whether to append LV2 directories from the per-user, user, and system
Nix profiles\.

_Type:_
boolean

_Default:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap.nix)

## programs\.reaper\.preferences\.plugIns\.lv2\.enableUserPaths

Whether to append the platform-specific LV2 paths (/Library/Audio/Plug-Ins/LV2 and ~/Library/Audio/Plug-Ins/LV2 on macOS), including %LV2_PATH%\.

_Type:_
boolean

_Default:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap.nix)

## programs\.reaper\.preferences\.plugIns\.lv2\.appendChannelCount

Append (Xch) for plug-ins with non-stereo I/O\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap.nix)

## programs\.reaper\.preferences\.plugIns\.lv2\.appendMaintainerName

Append the maintainer name to LV2 plug-in names\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap.nix)

## programs\.reaper\.preferences\.plugIns\.lv2\.appendMidi

Append (MIDI) for plug-ins with no audio I/O\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap.nix)

## programs\.reaper\.preferences\.plugIns\.lv2\.appendMono

Append (Mono) for plug-ins with single input/output\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap.nix)

## programs\.reaper\.preferences\.plugIns\.lv2\.mutable

Whether to merge the computed search paths with the existing on-disk
value instead of replacing it\. When true, paths added via REAPER’s UI
are preserved across activations\. When false, the INI key is
overwritten on every activation\. Only supported for list-valued
preferences\.

_Type:_
boolean

_Default:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap.nix)

## programs\.reaper\.preferences\.plugIns\.lv2\.searchPaths

Additional LV2 search paths written to `[reaper].lv2path_mac` on macOS
or `[reaper].lv2path_linux` on Linux\.
This key is always managed, but by default `mutable` is true,
meaning paths added via REAPER’s UI are preserved across
activations by merging them with the computed list\.

_Type:_
list of string

_Default:_

```nix
[ ]
```

_Example:_

```nix
[
  "~/.lv2"
]
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/lv2Clap.nix)

## programs\.reaper\.preferences\.plugIns\.onlyAllowOneFxChainWindowAtATime\.enable

Only allow one FX chain window at a time\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.onlyAllowOneFxChainWindowAtATime\.onlyIfAnyFxWindowIsOpen

Only if any FX window is open\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.onlyAllowOneFxChainWindowAtATime\.openTrackFxWindowOnTrackSelectionChange

Open track FX window on track selection change\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.onlyAllowOneFxFloatingAtATime\.enable

Only allow one FX floating at a time\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.onlyAllowOneFxFloatingAtATime\.excludeMasterTrackFx

Exclude master track FX\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.onlyAllowOneFxFloatingAtATime\.excludeMonitoringFx

Exclude monitoring FX\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.onlyAllowOneFxFloatingAtATime\.onePerTrack

One per track\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.onlyShowFxMatchingFilterString

Filter expression limiting the FX shown in the browser\. An empty string
clears the filter\.

_Type:_
null or string

_Default:_

```nix
null
```

_Example:_

```nix
"NOT VST2"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.preservePinMappingsWhenLoadingPresets

Preserve pin mappings when loading presets\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.promptToCreateRoutingWhenInsertingNewMultichannelInstruments

Prompt to create routing when inserting new multichannel instruments\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.reaimgui\.enableDocking

Enable docking by default\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui.nix)

## programs\.reaper\.preferences\.plugIns\.reaimgui\.enableKeyboardNavigation

Enable keyboard navigation by default\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui.nix)

## programs\.reaper\.preferences\.plugIns\.reaimgui\.enableWindowSplitting

Enable window splitting when docking\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui.nix)

## programs\.reaper\.preferences\.plugIns\.reaimgui\.alwaysCaptureKeyboardShortcuts

Always capture keyboard shortcuts from the global scope\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui.nix)

## programs\.reaper\.preferences\.plugIns\.reaimgui\.alwaysShowNavigationCursor

Always show the navigation cursor\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui.nix)

## programs\.reaper\.preferences\.plugIns\.reaimgui\.disableHardwareBlitting

Disable hardware blitting on the GDK backend\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui.nix)

## programs\.reaper\.preferences\.plugIns\.reaimgui\.dockWithShift

Dock only while holding Shift\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui.nix)

## programs\.reaper\.preferences\.plugIns\.reaimgui\.graphicsRenderer

GDK graphics renderer identifier (opengl3 on Linux)\.

_Type:_
null or (optionally newline-terminated) single-line string

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui.nix)

## programs\.reaper\.preferences\.plugIns\.reaimgui\.moveMouseWhenNavigating

Teleport the mouse cursor when navigating\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui.nix)

## programs\.reaper\.preferences\.plugIns\.reaimgui\.restoreWindowSettings

Restore window position, size, dock state and table settings\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui.nix)

## programs\.reaper\.preferences\.plugIns\.reaimgui\.transparentDocking

Make windows transparent when docking\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/reaimgui.nix)

## programs\.reaper\.preferences\.plugIns\.reascript\.clearConsoleBeforeRunning

Clear the console before running any ReaScript\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript.nix)

## programs\.reaper\.preferences\.plugIns\.reascript\.clearConsoleOnEmptyMessage

Clear the ReaScript console on an empty ShowConsoleMsg call\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript.nix)

## programs\.reaper\.preferences\.plugIns\.reascript\.doNotAutoOpenConsole

Do not automatically open the ReaScript console\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript.nix)

## programs\.reaper\.preferences\.plugIns\.reascript\.doubleClickJumpsToDefinition

Jump to the function definition on double-click\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript.nix)

## programs\.reaper\.preferences\.plugIns\.reascript\.ideColors

Space-separated IDE color values from the ide_colors entry in reaper\.ini\.

_Type:_
null or (optionally newline-terminated) single-line string

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript.nix)

## programs\.reaper\.preferences\.plugIns\.reascript\.ideWatchIntervalMs

IDE watch window update interval in milliseconds (the dialog displays seconds)\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript.nix)

## programs\.reaper\.preferences\.plugIns\.reascript\.luaTimeoutSeconds

Timeout limit for Lua ReaScripts in seconds\.

_Type:_
null or signed integer or floating point number

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript.nix)

## programs\.reaper\.preferences\.plugIns\.reascript\.maximumAutocompleteSuggestions

Maximum visible autocomplete suggestions\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript.nix)

## programs\.reaper\.preferences\.plugIns\.reascript\.outputErrorsWhenIdeOpen

Output errors to the console when the IDE is open\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript.nix)

## programs\.reaper\.preferences\.plugIns\.reascript\.python\.enable

Whether to enable Python support in REAPER\.

_Type:_
boolean

_Default:_

```nix
false
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript.nix)

## programs\.reaper\.preferences\.plugIns\.reascript\.python\.package

Python package made available to REAPER for Python ReaScripts when
using the module’s default `programs.reaper.package`\.

_Type:_
package

_Default:_

```nix
pkgs.python3
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript.nix)

## programs\.reaper\.preferences\.plugIns\.reascript\.python\.libraryDirectory

Custom Python library directory\. When Python is enabled, this defaults to the package’s lib directory\.

_Type:_
null or (optionally newline-terminated) single-line string

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript.nix)

## programs\.reaper\.preferences\.plugIns\.reascript\.python\.libraryName

Python shared library filename\. When Python is enabled, this defaults to the library from the selected package\.

_Type:_
null or (optionally newline-terminated) single-line string

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/ReaScript.nix)

## programs\.reaper\.preferences\.plugIns\.recentlyUsedListMax

Maximum number of FX in the recently used list\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Example:_

```nix
30
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.showCommentFieldAboveFxUi

Show comment field above FX UI\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.showCurrentTrackFxInFxButtonRightClickMenu

Show current track FX in FX button right-click menu\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.showFxChainButtonsAboveFxList

Show FX chain buttons above FX list\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.showFxListOnRightSideOfFxChainWindow

Show FX list on right side of FX chain window\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.showFxStateAsAccessibleTextInName

Show FX state as accessible text in name\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins](file:///home/max/Projects/reaper-flake/modules/preferences/plugins)

## programs\.reaper\.preferences\.plugIns\.vst\.enableNixPaths

Whether to append VST and VST3 directories from the per-user, user, and
system Nix profiles\.

_Type:_
boolean

_Default:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/vst\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/vst.nix)

## programs\.reaper\.preferences\.plugIns\.vst\.enableUserPaths

Whether to append `~/.vst` and `~/.vst3` on Linux, or the VST and VST3
directories under `/Library/Audio/Plug-Ins` and `~/Library/Audio/Plug-Ins`
on macOS\.

_Type:_
boolean

_Default:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/vst\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/vst.nix)

## programs\.reaper\.preferences\.plugIns\.vst\.allowCompleteUnload

Allow complete unload of VST plug-ins\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/vst\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/vst.nix)

## programs\.reaper\.preferences\.plugIns\.vst\.bypassAudioWhileOpeningConfig

Bypass audio while opening the plug-in configuration window\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/vst\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/vst.nix)

## programs\.reaper\.preferences\.plugIns\.vst\.defaultToGenericUi

Default VST to the generic UI\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/vst\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/vst.nix)

## programs\.reaper\.preferences\.plugIns\.vst\.doNotFlushSynthesizers

Do not flush synthesizer plug-ins on stop/reset\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/vst\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/vst.nix)

## programs\.reaper\.preferences\.plugIns\.vst\.doNotSendNoteOffsOrPitchReset

Do not send note-offs or pitch reset messages on stop/reset\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/vst\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/vst.nix)

## programs\.reaper\.preferences\.plugIns\.vst\.informPluginsOfOfflineRendering

Inform plug-ins of offline rendering state\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/vst\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/vst.nix)

## programs\.reaper\.preferences\.plugIns\.vst\.knobMode

VST knob mode\.

_Type:_
null or one of “circular”, “default”, “linear”, “relative”

_Default:_

```nix
null
```

_Example:_

```nix
"default"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/vst\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/vst.nix)

## programs\.reaper\.preferences\.plugIns\.vst\.mutable

Whether to merge the computed search paths with the existing on-disk
value instead of replacing it\. When true, paths added via REAPER’s UI
are preserved across activations\. When false, the INI key is
overwritten on every activation\. Only supported for list-valued
preferences\.

_Type:_
boolean

_Default:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/vst\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/vst.nix)

## programs\.reaper\.preferences\.plugIns\.vst\.parameterAutomationNotifications

Handling of parameter automation notifications\.

_Type:_
null or one of “ignoreAll”, “ignoreOutsideUiThread”, “ignoreWhenClosed”, “processAll”

_Default:_

```nix
null
```

_Example:_

```nix
"ignoreWhenClosed"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/vst\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/vst.nix)

## programs\.reaper\.preferences\.plugIns\.vst\.scanOnStartup

Scan new or updated VST plug-ins on startup\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/vst\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/vst.nix)

## programs\.reaper\.preferences\.plugIns\.vst\.searchPaths

Additional VST(3) search paths written to `[reaper].vstpath` on Linux,
`vstpath_arm64` on Apple Silicon, or `vstpath64` on Intel macOS\.
This key is always managed, but by default `mutable` is true,
meaning paths added via REAPER’s UI are preserved across
activations by merging them with the computed list\.

_Type:_
list of string

_Default:_

```nix
[ ]
```

_Example:_

```nix
[
  "~/Documents/vsts"
  "~/Downloads/vst3"
]
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/vst\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/vst.nix)

## programs\.reaper\.preferences\.plugIns\.vst\.uad1SynchronousMode

Use UAD-1 synchronous mode (requires disabling anticipative FX processing)\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/plugins/vst\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/plugins/vst.nix)

## programs\.reaper\.preferences\.project\.backups\.autoSave\.autoSaveInterval\.minutes

Auto-save interval in minutes\.

_Type:_
null or integer between 1 and 35791394 (both inclusive)

_Default:_

```nix
null
```

_Example:_

```nix
15
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.autoSave\.autoSaveInterval\.mode

When REAPER may auto-save\.

_Type:_
null or one of “anyTime”, “whenNotRecording”, “whenStopped”

_Default:_

```nix
null
```

_Example:_

```nix
"whenNotRecording"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.autoSave\.autoSavePathForUnsavedProjects\.path

Auto-save path for unsaved projects\.

_Type:_
null or string

_Default:_

```nix
null
```

_Example:_

```nix
"/tmp/reaper-unsaved"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.autoSave\.autoSaveToProjectFile

Whether REAPER auto-saves directly to the project file\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.autoSave\.autoSaveToTimestampedFileInAdditionalDirectory\.enable

Auto-save to timestamped file in additional directory\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.autoSave\.autoSaveToTimestampedFileInAdditionalDirectory\.limitBackupsToMostRecent\.enable

Whether additional-directory auto-saved backups are limited to the most recent count\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.autoSave\.autoSaveToTimestampedFileInAdditionalDirectory\.limitBackupsToMostRecent\.count

Limit timestamped backup files in an alternate path to a maximum
number of copies or unique days, for either a given project or
for all backups\.

_Type:_
null or integer between 0 and 2147483647 (both inclusive)

_Default:_

```nix
null
```

_Example:_

```nix
50
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.autoSave\.autoSaveToTimestampedFileInAdditionalDirectory\.limitBackupsToMostRecent\.mode

Scope and unit for the additional-directory auto-save backup limit\.

_Type:_
null or one of “copiesForAllProjects”, “copiesForCurrentProject”, “uniqueDaysForAllProjects”, “uniqueDaysForCurrentProject”

_Default:_

```nix
null
```

_Example:_

```nix
"copiesForCurrentProject"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.autoSave\.autoSaveToTimestampedFileInAdditionalDirectory\.path

REAPER can automatically save timestamped project files to this folder\.

_Type:_
null or string

_Default:_

```nix
null
```

_Example:_

```nix
"/tmp/reaper-projects"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.autoSave\.autoSaveToTimestampedFileInProjectDirectory\.enable

This option enables automatic saving of your project to an extra timestamped file\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.autoSave\.autoSaveToTimestampedFileInProjectDirectory\.limitAutoSavedBackupsToMostRecent\.enable

Limit timestamped auto-save backup files to a maximum number of copies or unique days for a given project\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.autoSave\.autoSaveToTimestampedFileInProjectDirectory\.limitAutoSavedBackupsToMostRecent\.count

Limit timestamped auto-save backup files to a maximum number of copies or unique days for a given project\.

_Type:_
null or integer between 0 and 2147483647 (both inclusive)

_Default:_

```nix
null
```

_Example:_

```nix
50
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.autoSave\.autoSaveToTimestampedFileInProjectDirectory\.limitAutoSavedBackupsToMostRecent\.unit

Limit timestamped auto-save backup files to a maximum number of copies or unique days for a given project\.

_Type:_
null or one of “copies”, “uniqueDays”

_Default:_

```nix
null
```

_Example:_

```nix
"copies"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.autoSave\.autoSaveToTimestampedFileInProjectDirectory\.saveAutoSavedProjectBackupsToAutoSavesProjectSubdirectory

Controls whether timestamped auto-saved files are saved alongside the project or in the AutoSaves directory\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.autoSave\.autoSaveUnsavedProjectsToTemporaryFile

If enabled, unsaved projects will be saved automatically to
temporary files to be possibly re-loaded on relaunch (if configured
to load last project)\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.whenSaving\.preserveAllPreviouslySavedVersionsOfProjectInOneLargeProjectRppBak

Whether REAPER preserves all previous saved project versions in one large `<project>.rpp-bak` file\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
false
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.whenSaving\.preservePreviouslySavedVersionOfProjectAsProjectRppBak

Whether REAPER preserves the previous project version as `<project>.rpp-bak` when saving\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.whenSaving\.preservePreviouslySavedVersionsOfProjectAsProjectTimestampRppBak\.enable

Whether REAPER preserves previously saved project versions as timestamped `.rpp-bak` files\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.whenSaving\.preservePreviouslySavedVersionsOfProjectAsProjectTimestampRppBak\.limitBackupsToMostRecent\.enable

Whether timestamped save backups are limited to the most recent count\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.whenSaving\.preservePreviouslySavedVersionsOfProjectAsProjectTimestampRppBak\.limitBackupsToMostRecent\.count

Most recent save-backup copies or unique days to keep\.

_Type:_
null or integer between 0 and 2147483647 (both inclusive)

_Default:_

```nix
null
```

_Example:_

```nix
50
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.whenSaving\.preservePreviouslySavedVersionsOfProjectAsProjectTimestampRppBak\.limitBackupsToMostRecent\.unit

Unit for the timestamped save-backup limit\.

_Type:_
null or one of “copies”, “uniqueDays”

_Default:_

```nix
null
```

_Example:_

```nix
"copies"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.backups\.whenSaving\.preservePreviouslySavedVersionsOfProjectAsProjectTimestampRppBak\.saveTimestampedBackupsToBackupsProjectSubdirectory

Whether timestamped save backups are written to the project’s `Backups` subdirectory\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/backups\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/backups.nix)

## programs\.reaper\.preferences\.project\.defaultProjectTemplate

Project file REAPER uses as the template when creating new projects\.

_Type:_
null or string

_Default:_

```nix
null
```

_Example:_

```nix
"/home/user/.config/REAPER/ProjectTemplates/default.RPP"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project](file:///home/max/Projects/reaper-flake/modules/preferences/project)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.applyFadeInFadeOutCrossfadePreferencesToMidiItems

Apply the above fade/crossfade settings, and the project auto-crossfade setting, to MIDI items\. Fades on MIDI items affect note velocities, not MIDI volume\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.defaultCrossfadeLength

The default crossfade length, in seconds\.

_Type:_
null or signed integer or floating point number

_Default:_

```nix
null
```

_Example:_

```nix
0.08
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.defaultCrossfadeShape

The default crossfade shape\.

_Type:_
null or one of “centerDip”, “centerGap”, “centerOverlap”, “equalGain”, “equalPower”, “smoothS”, “steepS”

_Default:_

```nix
null
```

_Example:_

```nix
crossfadeShapes.centerDip
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.defaultFadeInFadeOutLength

The default fade-in/fade-out length, in seconds\.

_Type:_
null or signed integer or floating point number

_Default:_

```nix
null
```

_Example:_

```nix
0.05
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.defaultFadeInFadeOutShape

The default fade-in/fade-out shape\.

_Type:_
null or one of “exponential”, “gentleS”, “linear”, “logarithmic”, “strongExp”, “strongLog”, “strongS”

_Default:_

```nix
null
```

_Example:_

```nix
fadeInOutShapes.exponential
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.defaultStretchMarkerFadeSizeForNewItem

Default stretch marker crossfade size for new items, in milliseconds\. Change existing items through media item properties\.

_Type:_
null or signed integer or floating point number

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.fixedLaneCompAreas

Automatically fade-in/fade-out and crossfade fixed-lane comp areas\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.importedMediaItems\.fadeInFadeOut

Automatically fade-in/fade-out imported media items\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.limitSplitCreatedFadeCrossfadeTo\.enable

Whether splits limit created fade/crossfade lengths to a fixed number of pixels instead of a percentage of the visible arrange view\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.limitSplitCreatedFadeCrossfadeTo\.pixels

Maximum fade/crossfade length created by splits, in pixels\.

_Type:_
null or (unsigned integer, meaning >=0)

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.recordedMediaItems\.fadeInFadeOut

Automatically fade-in/fade-out newly recorded media items\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.recordedMediaItems\.overlap

Overlap and crossfade when a new recording overlaps existing media items\.

_Type:_
null or one of “noCrossfade”, “overlapAndCrossfade”, “respectToolbarAutoCrossfadeButton”

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.rightClickOnCrossfadeSetsFadeShapeForOnlyOneSideOfTheCrossfade

Right-click a fade or crossfade to change the fade shape\. For a crossfade, right-click can change the shape of both sides, or one side only\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.splitMediaItems\.fadeInFadeOut

Automatically fade-in/fade-out media items created by splitting\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.splitMediaItems\.overlap

Overlap and crossfade when splitting media items\.

_Type:_
null or one of “noCrossfade”, “overlapAndCrossfade”, “respectToolbarAutoCrossfadeButton”

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.splitMediaItems\.overlapCrossfadePosition

Crossfade to the left, right, or center when splitting media items\.

_Type:_
null or one of “center”, “left”, “right”

_Default:_

```nix
null
```

_Example:_

```nix
crossfadePositions.left
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.trimContentBehindMediaEditsEnabled

Overlap and crossfade when editing with ‘trim content behind media items’ enabled\.

_Type:_
null or one of “noCrossfade”, “overlapAndCrossfade”, “respectToolbarAutoCrossfadeButton”

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemFadeDefaults\.trimContentBehindRazorEditsEnabled

Overlap and crossfade when editing with ‘trim content behind razor edits’ enabled\.

_Type:_
null or one of “noCrossfade”, “overlapAndCrossfade”, “respectToolbarAutoCrossfadeButton”

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-fade-defaults.nix)

## programs\.reaper\.preferences\.project\.itemLoopDefaults\.loopSourceFor\.gluedItems

Enable the ‘loop source’ attribute for glued items\. Dragging the right edge of the item will automatically loop the media\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-loop-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-loop-defaults.nix)

## programs\.reaper\.preferences\.project\.itemLoopDefaults\.loopSourceFor\.importedItems

Enable the ‘loop source’ attribute for imported media items\. Dragging the right edge of the item will automatically loop the media\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-loop-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-loop-defaults.nix)

## programs\.reaper\.preferences\.project\.itemLoopDefaults\.loopSourceFor\.midiItems

Enable the ‘loop source’ attribute for new MIDI items\. Dragging the right edge of the item will automatically loop the media\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-loop-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-loop-defaults.nix)

## programs\.reaper\.preferences\.project\.itemLoopDefaults\.loopSourceFor\.recordedItems

Enable the ‘loop source’ attribute for recorded audio items\. Dragging the right edge of the item will automatically loop the media\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-loop-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-loop-defaults.nix)

## programs\.reaper\.preferences\.project\.itemLoopDefaults\.timeSelectionAutoPunchAudioRecordingCreatesLoopableSelection

When auto-punch recording into a time selection, loop the time selection’s content when extending the edges of the resulting item\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/item-loop-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/item-loop-defaults.nix)

## programs\.reaper\.preferences\.project\.openPropertiesOnNewProject

Whether REAPER opens Project Settings when creating a new project\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project](file:///home/max/Projects/reaper-flake/modules/preferences/project)

## programs\.reaper\.preferences\.project\.projectLoading\.lookForProjectMediaInProjectDirectoryBeforeQualifiedPath

Whether REAPER looks for project media in the project directory before using its qualified path\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project](file:///home/max/Projects/reaper-flake/modules/preferences/project)

## programs\.reaper\.preferences\.project\.projectLoading\.promptWhenFilesAreNotFound

Whether REAPER prompts when files are not found while loading a project\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project](file:///home/max/Projects/reaper-flake/modules/preferences/project)

## programs\.reaper\.preferences\.project\.projectLoading\.showLoadStatusAndSplash

Whether REAPER shows load status and the splash screen while loading projects\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project](file:///home/max/Projects/reaper-flake/modules/preferences/project)

## programs\.reaper\.preferences\.project\.projectSaving\.defaultSaveAsWildcardPattern

Default wildcard pattern used by Save Project As\.

_Type:_
null or string

_Default:_

```nix
null
```

_Example:_

```nix
"$project"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project](file:///home/max/Projects/reaper-flake/modules/preferences/project)

## programs\.reaper\.preferences\.project\.projectSaving\.saveFileReferencesWithRelativePathnames

Whether project file references are saved with relative pathnames\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project](file:///home/max/Projects/reaper-flake/modules/preferences/project)

## programs\.reaper\.preferences\.project\.projectSaving\.saveNewVersionSuffix

Filename suffix used by Save New Version of Project\.

_Type:_
null or string

_Default:_

```nix
null
```

_Example:_

```nix
"_001"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project](file:///home/max/Projects/reaper-flake/modules/preferences/project)

## programs\.reaper\.preferences\.project\.promptToSaveOnNewProject

Whether REAPER prompts to save when creating a new project\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Example:_

```nix
true
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project](file:///home/max/Projects/reaper-flake/modules/preferences/project)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.armNewEnvelopes

Arm new envelopes by default\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.automationMode

Default automation mode for new tracks\.

_Type:_
null or one of “latch”, “latchPreview”, “read”, “touch”, “trimRead”, “write”

_Default:_

```nix
null
```

_Example:_

```nix
"trimRead"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.envelopePointShape

Default envelope point shape for new track envelopes\.

_Type:_
null or one of “bezier”, “fastEnd”, “fastStart”, “linear”, “slowStartEnd”, “square”

_Default:_

```nix
null
```

_Example:_

```nix
"linear"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.fixedItemLanes

Enable fixed item lanes for new tracks\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.fixedLaneDefaults\.allowEditingSourceMediaWhileComping

Allow editing source media while comping\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.fixedLaneDefaults\.automaticallyDeleteEmptyLanesAtBottomOfTrack

Automatically delete empty lanes at bottom of track\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.fixedLaneDefaults\.createCompAreasForNewRecordingWhileComping

Create comp areas for new recording while comping\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.fixedLaneDefaults\.hideLaneButtons

Hide lane buttons\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.fixedLaneDefaults\.laneSize

Default fixed lane size\.

_Type:_
null or one of “smallLanes”, “bigLanes”

_Default:_

```nix
null
```

_Example:_

```nix
"bigLanes"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.fixedLaneDefaults\.mediaItemsInHigherNumberedLanesMaskPlaybackOfLowerNumberedLanes

Media items in higher numbered lanes mask playback of lower numbered lanes\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.fixedLaneDefaults\.newRecordingBehavior

Default behavior for new recording with fixed lanes\.

_Type:_
null or one of “newRecordingAddsLanesInLayersMultipleLanesPlayAtOnce”, “newRecordingAddsLanesNewLanesPlayExclusively”, “newRecordingDoesNotAddLanesRecordIntoPlayingLane”

_Default:_

```nix
null
```

_Example:_

```nix
"newRecordingAddsLanesNewLanesPlayExclusively"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.fixedLaneDefaults\.showPlayOnlyOneLane

Show/play only one lane\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.freeItemPositioning

Enable free item positioning for new tracks\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.mainParentSend

Enable the Main (parent) send for new tracks\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.newVolumeEnvelopes\.scaling

Scaling used for new volume envelopes\.

_Type:_
null or one of “amplitude”, “volumeFader”

_Default:_

```nix
null
```

_Example:_

```nix
"volumeFader"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.newVolumeEnvelopes\.warnWhenChangingScalingChangesEnvelopeSound

Whether REAPER warns when changing envelope scaling changes the envelope’s sound\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.recordArm

Whether new tracks are record-armed\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.recordConfig\.automaticRecordArmWhenTrackSelected

Automatic record-arm when track selected\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.recordConfig\.input

Input selection as REAPER’s native `deftrackrecinput` value\. Use `-1`
for Input: None\. Audio inputs are zero-based: `0` is mono channel 1,
`7` is mono channel 8, `1024 + n` selects a stereo pair beginning at
channel `n + 1`, and `2048 + n` selects a multichannel input beginning
at channel `n + 1`\. MIDI uses bit `4096` plus encoded device and channel
fields; for example, `6112` is All MIDI Inputs on all channels and
`6113` is All MIDI Inputs on channel 1\. Specific MIDI-device values are
hardware-dependent and may not be portable between machines\.

_Type:_
null or signed integer

_Default:_

```nix
null
```

_Example:_

```nix
-1
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.recordConfig\.monitorInput

Monitor Input mode\.

_Type:_
null or one of “monitorInput”, “monitorInputTapeAutoStyle”, “off”

_Default:_

```nix
null
```

_Example:_

```nix
"monitorInput"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.recordConfig\.monitorTrackMediaWhenRecording

Monitor track media when recording\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.recordConfig\.preservePdcDelayedMonitoringInRecordedItems

Preserve PDC delayed monitoring in recorded items\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.recordConfig\.record

Record mode\.

_Type:_
null or one of “recordDisableInputMonitoringOnly”, “recordInputAudioOrMidi”, “recordInputForceMidi”, “recordInputForceMono”, “recordInputForceMultichannel”, “recordInputForceStereo”, “recordMidiOverdub”, “recordMidiReplace”, “recordMidiTouchReplace”, “recordOutputMidi”, “recordOutputMono”, “recordOutputMonoLatencyCompensated”, “recordOutputMultichannel”, “recordOutputMultichannelLatencyCompensated”, “recordOutputStereo”, “recordOutputStereoLatencyCompensated”

_Default:_

```nix
null
```

_Example:_

```nix
"recordInputAudioOrMidi"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.sendsTrackHardwareOutputs\.hardwareOutputGain

Hardware output gain in dB for new track hardware outputs\.

_Type:_
null or signed integer or floating point number

_Default:_

```nix
null
```

_Example:_

```nix
1.0
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.sendsTrackHardwareOutputs\.sendGain

Send gain in dB for new sends\.

_Type:_
null or signed integer or floating point number

_Default:_

```nix
null
```

_Example:_

```nix
1.0
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.sendsTrackHardwareOutputs\.sendHardwareOutputMode

Default routing mode for new sends and track hardware outputs\.

_Type:_
null or one of “postFaderPostPan”, “postFx”, “preFaderPostFx”, “preFx”

_Default:_

```nix
null
```

_Example:_

```nix
"postFaderPostPan"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.sendsTrackHardwareOutputs\.sendsSendAudioByDefault

Whether new sends send audio by default\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.sendsTrackHardwareOutputs\.sendsSendMidiByDefault

Whether new sends send MIDI by default\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.showInMixer

Whether new tracks are shown in the mixer\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.trackHeightInNewProjects

Track height in new projects\.

_Type:_
null or one of “large”, “medium”, “small”, “useCurrent”

_Default:_

```nix
null
```

_Example:_

```nix
"medium"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.trackMeterDisplay\.display

Track meter display\.

_Type:_
null or one of “combinedRms”, “lufsM”, “lufsSReadoutCurrent”, “lufsSReadoutMaximum”, “multichannelPeaks”, “stereoPeaks”, “stereoRms”

_Default:_

```nix
null
```

_Example:_

```nix
"stereoPeaks"
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.trackMeterDisplay\.displayGainReductionForPlugInsThatSupportIt

Display gain reduction for plug-ins that support it\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.trackMeterDisplay\.lufsMeasuresFirstTwoChannelsOnlyIgnoreSidechain

LUFS measures first two channels only (ignore sidechain)\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.trackVolumeFaderGain

Track volume fader gain in dB for new tracks\.

_Type:_
null or signed integer or floating point number

_Default:_

```nix
null
```

_Example:_

```nix
1.0
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.visibleEnvelopes\.mute

Whether new tracks show the mute envelope\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.visibleEnvelopes\.pan

Whether new tracks show the pan envelope\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.visibleEnvelopes\.preFxPan

Whether new tracks show the pre-FX pan envelope\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.visibleEnvelopes\.preFxVolume

Whether new tracks show the pre-FX volume envelope\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)

## programs\.reaper\.preferences\.project\.trackSendDefaults\.visibleEnvelopes\.volume

Whether new tracks show the volume envelope\.

_Type:_
null or boolean

_Default:_

```nix
null
```

_Declared by:_

- [/home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults\.nix](file:///home/max/Projects/reaper-flake/modules/preferences/project/track-send-defaults.nix)
