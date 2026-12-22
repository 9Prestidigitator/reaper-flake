# Modular example flake

This directory is a complete REAPER Home Manager configuration that can also be imported as a reusable module. Its direct inputs are `nixpkgs`, Home Manager, and `reaper-flake`.

If you previously installed js_ReaScriptAPI or ReaImGui through ReaPack, follow the [migration steps](../reapack.md#switching-from-reapack-to-native-extensions) before using this example.

The enabled example is an opinionated, community-informed music-production setup. It combines the strongest recurring recommendations with portable ergonomic choices that make the flake's capabilities concrete:

- [`preferences.nix`](preferences.nix) covers project safety, backups, track and
  item defaults, low-latency monitoring, visual feedback, MIDI editing, mouse
  behavior, and media handling.
- [`extensions.nix`](extensions.nix) installs SWS, ReaPack, ReaImGui, js_ReaScriptAPI, and the Reapertips
  theme, plus a curated set of editing, MIDI, composition, navigation, and
  rendering tools, examples of additional community repositories, and a useful
  SWS color palette.
- [`actions.nix`](actions.nix), [`menus.nix`](menus.nix), and
  [`layout.nix`](layout.nix) demonstrate declarative scripts, shortcuts,
  custom actions, toolbars, menus, windows, docks, and panels.

## Optional Windows plugins

To opt in, uncomment the `yabridge-flake` input and all three optional imports in [flake.nix](flake.nix). The standalone module supplies the bridge and the REAPER compatibility module enables the `programs.reaper.yabridge` options in [yabridge.nix](yabridge.nix). This example uses pinned master with an existing `~/.wine-audio` prefix and Wine installed separately. Remove `wine.install = false;` to install Wine through Home Manager.

**Review `sync.prune` before enabling this example.** The separate REAPER resource directory does not isolate yabridgectl's registry or plugin wrappers. The example enables automatic removal of verified orphaned centralized wrappers shared by all your DAWs. For a first run, set `prune = false;` and review `yabridgectl status` after activation.

See the [option reference](../yabridge.md#option-reference) and [sync and cleanup guide](../yabridge.md#activation-and-cleanup).

After activation, use `yabridge-run general status` to check the prefix and `yabridge-run general --sync "$HOME/Downloads/Setup.exe"` to install and discover plugins. See [running Windows installers](../yabridge.md#run-windows-installers) for MSI, CMD, Winetricks and desktop integration.
