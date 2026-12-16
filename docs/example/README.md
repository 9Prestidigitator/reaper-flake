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
