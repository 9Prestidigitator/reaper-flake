<p align="center">
  <img src="docs/assets/banner.png" alt="reaper-flake — REAPER and Nix, with a collage of themes, instruments, and effects" width="960">
</p>

# reaper-flake

Declarative REAPER packages and Home Manager configuration with Nix.

[![REAPER 7.86](https://img.shields.io/badge/REAPER-7.86-informational)](https://www.reaper.fm/)
[![ReaPack 1.2.6](https://img.shields.io/badge/ReaPack-1.2.6-informational)](https://reapack.com/)
[![SWS 2.14.0.7](https://img.shields.io/badge/SWS-2.14.0.7-informational)](https://www.sws-extension.org/)
[![ReaImGui 0.10.0.5](https://img.shields.io/badge/ReaImGui-0.10.0.5-informational)](https://codeberg.org/cfillion/reaimgui)
[![js_ReaScriptAPI 1.310](https://img.shields.io/badge/js__ReaScriptAPI-1.310-informational)](https://github.com/juliansader/js_ReaScriptAPI)

<p align="center">
  <a href="#quick-start">Quick start</a> ·
  <a href="docs/example/README.md">Example configuration</a> ·
  <a href="#themes-and-assets">Themes &amp; screenshots</a> ·
  <a href="#option-coverage">Option coverage</a>
</p>

reaper-flake provides a Home Manager module for configuring REAPER on NixOS, other Linux systems, and macOS. It also packages REAPER, ReaPack, SWS, ReaImGui, js_ReaScriptAPI, themes, and the experimental [Wayland SWELL library](#native-wayland-swell).

The module updates only the values declared in Nix. REAPER remains free to manage its other settings and runtime state, so you can continue using the GUI for options that are not yet exposed.

## Quick start

Add the flake to your inputs:

```nix
{
  inputs.reaper-flake.url = "github:9Prestidigitator/reaper-flake";
}
```

Import the Home Manager module and enable REAPER in the Home Manager configuration for your user. For example, a minimal standalone Home Manager flake could look like this:

```nix
{
  description = "Home Manager configuration with REAPER";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    reaper-flake.url = "github:9Prestidigitator/reaper-flake";
  };

  outputs = inputs @ { nixpkgs, home-manager, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
    in {
      homeConfigurations.your-user = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;

        extraSpecialArgs = { inherit inputs; };

        modules = [
          inputs.reaper-flake.homeModules.reaper
          ({ ... }: {
            home = {
              username = "your-user";
              homeDirectory = "/home/your-user";
              stateVersion = "25.05";
            };

            programs.reaper = {
              enable = true;

              extensions = {
                reapack.enable = true;
                sws = {
                  enable = true;
                  colors = [
                    "#F5E0E6"
                    "#F2CDCD"
                    "#F5C2E7"
                    "#CBA6F7"
                  ];
                };
              };

              preferences = {
                general.startupSettings.showSplashScreenOnStartup = false;
                project.trackSendDefaults.trackVolumeFaderGain = -10.0;
                plugIns.reascript.python.enable = true;
              };
            };
          })
        ];
      };
    };
}
```

Replace `your-user`, the home directory, and `system` with your values, then apply it with `home-manager switch --flake .#user`. On NixOS, import the module in your existing Home Manager configuration instead of creating a standalone `homeConfigurations` output. REAPER must be closed while Home Manager activates changes; this protects the generated values from being overwritten by REAPER’s in-memory state.

For a larger configuration covering themes, layouts, menus, actions, preferences, and ReaPack, see the [modular example flake](docs/example/README.md).

## What it supports

- REAPER preferences, including INI values and shared bitfields.
- [Keyboard and mousewheel shortcuts grouped by action section](docs/actions.md#group-shortcuts-by-action-section), custom actions, and scripts.
- Menus, context menus, main and MIDI toolbars, floating toolbars, submenus, labels, and toolbar flags.
- Windows, docks, panels, transport placement, and layout state.
- ReaPack repositories, synchronization settings, and individual packages.
- SWS and its 16-slot custom color palette.
- REAPER themes and theme packages, including `.ReaperTheme`/`.ReaperThemeZip` assets, scripts, and fonts. Direct `theme.colorThemes` links currently accept `.ReaperThemeZip` files; packages can provide either format.
- [Plug-ins preferences](#plug-ins-preferences), including FX windows, compatibility, VST, LV2/CLAP, ARA, ReaScript, Extensions, and ReaImGui.
- Linux SWELL color themes and the experimental native-Wayland build.
- Additional runtime libraries for community extensions and plug-ins.

For Windows VST2, VST3, and CLAP plugins on x86-64 Linux, there's [yabridge-flake](https://github.com/9Prestidigitator/yabridge-flake). It's standalone Home Manager module manages yabridge Wine prefixes and configuration.

The option names generally follow the labels in REAPER’s Preferences window. Enumerations and shared constants are provided by the module’s library arguments, for example `reaperActions`, `reaperMenus`, `reaperAppearance`, and `reaperWindows`.

## Import existing settings with reaper2nix

`reaper2nix` turns settings from an existing REAPER resource directory into a nested, pasteable `programs.reaper` configuration. This provides a convenient starting point when REAPER has already been configured through its GUI:

```console
nix run github:9Prestidigitator/reaper-flake#reaper2nix -- ~/.config/REAPER
```

REAPER stores both durable configuration and mutable application state in its resource files. For that reason, `reaper2nix` is intentionally schema-driven: it emits only settings represented by public Nix options and semantic adapters. It does not convert every INI key, and it skips files for which the schema has no definition. Close REAPER before importing if you want its latest in-memory GUI changes to be written to disk first.

The semantic importers include extension loading preferences from `reaper-extensions.ini`, actions and key bindings from `reaper-kb.ini`, envelope color overrides from `reaper-env-colors.ini`, menus and toolbars from `reaper-menu.ini`, mouse modifiers from `reaper-mouse.ini`, layout, and ReaPack repositories and installed packages. Menu imports preserve nested submenus, separators, disabled labels, toolbar icons, text-icon modes, and toolbar flags.

Generated output retains proper Nix nesting. To inspect only one option or subtree, pass its complete public path:

```console
nix run .#reaper2nix -- --options programs.reaper.preferences ~/.config/REAPER
```

`--options` can be repeated to select multiple independent subtrees and can also target an exact leaf. Useful additional flags include:

- `--show-unmapped` reports unmapped keys in schema-declared INI files without adding them to the generated configuration.
- `--all-keys` emits unmapped keys from schema-declared INI files as low-level `programs.reaper.ini` declarations. It does not scan files absent from the schema. Review this output carefully because supported files may also contain runtime state.
- `--reapack-exact-versions` records every installed ReaPack package version. By default, exact versions are retained only for pinned packages.
- `--schema PATH` uses an explicitly supplied schema instead of the bundled or activated schema.

The importer reads ReaPack repositories and preferences from `reapack.ini`. The patched ReaPack extension separately exports its installed-package registry into a versioned snapshot that `reaper2nix` can read without accessing ReaPack's SQLite database directly. Start REAPER once with the patched extension installed before importing ReaPack package state. See [docs/reapack.md](docs/reapack.md) for snapshot and version behavior, and [docs/internal.md](docs/internal.md) for schema and adapter details.

## Plug-ins preferences

Use `programs.reaper.preferences.plugIns` for the Plug-ins tree. The [option reference](docs/preferences.md) lists each setting, and the [example configuration](docs/example/preferences.nix) shows how to combine them.

```nix
programs.reaper.preferences.plugIns = {
  compatibility.preZeroOutputBuffers = true;
  vst.knobMode = "relative";
  lv2.appendMaintainerName = false;
  ara.poolEdits = true;
  reascript.ideWatchIntervalMs = 500;
  reaimgui.dockWithShift = true;
};
```

VST, LV2 and CLAP search paths include Nix profiles and user directories by default. Each format has its own `searchPaths`, `enableNixPaths`, `enableUserPaths` and `mutable` options. Other controls can be left unset to preserve existing settings.

Install extensions with `programs.reaper.extensions`. To control loading by filename, set e.g. `programs.reaper.preferences.plugIns.extensions.enabled."reaper_imgui-x86_64.so" = true;`. Use the exact filename shown in Preferences. Restart REAPER after changing extension loading or ARA support. The ReaImGui page appears when the extension is loaded. The renderer and hardware blitting options target its GDK backend.

## Native ReaScript extensions

Enable either extension independently. Both default to disabled. Nix builds both extensions from pinned upstream source. Home Manager links their files into the managed REAPER resource directory. They work without ReaPack, including on the first launch.

```nix
programs.reaper = {
  enable = true;
  extensions = {
    reaimgui.enable = true;
    jsReaScriptAPI.enable = true;
  };
};
```

- [ReaImGui](https://codeberg.org/cfillion/reaimgui) includes the Lua and Python bindings, `gfx2imgui.lua`, a demo script and the API reference. To run the demo, load `Scripts/ReaTeam Extensions/API/ReaImGui_Demo.lua` from the Actions window.
- [js_ReaScriptAPI](https://github.com/juliansader/js_ReaScriptAPI) adds window, drawing and input functions.

Both packages target x86-64 and ARM64 on Linux and macOS. The same configuration works on all four targets. If a package is unavailable on the host platform, Home Manager warns and skips that extension. No extra `programs.reaper.packages` entries are needed for these builds.

To build the extensions without activating Home Manager, run `nix build .#reaimgui .#js-reascriptapi --no-link` from the flake checkout. ReaImGui builds its pinned Dear ImGui, WDL and REAPER SDK sources and generates the bindings and API reference. js_ReaScriptAPI uses the customized WDL sources from its development repository.

With REAPER closed and the module enabled, Home Manager updates managed links for SWS, ReaPack, ReaImGui and js_ReaScriptAPI on activation. Disabling an extension removes its managed links. Existing regular files and links you replaced are preserved with a warning when they block installation.

ReaImGui and js_ReaScriptAPI each accept a `package` override. Custom derivations must expose `passthru.resourcePaths`, a list of relative paths such as `UserPlugins/reaper_js_ReaScriptAPI64.so` that exist under the package root.

**Already using ReaPack?** You can remove the corresponding entries from `reapack.packagesByRepository` or `reapack.packages` and enable the native options in one activation. Launch REAPER to let ReaPack uninstall its managed copies, then restart through the managed launcher. See the [migration steps](docs/reapack.md#switching-from-reapack-to-native-extensions) for manual installs and empty package lists.

## Runtime libraries for extensions

On Linux, some community extensions and plug-ins expect libraries such as GTK or libpng to be available through the process environment. Add the required Nix packages to `programs.reaper.packages`; the REAPER wrapper adds their `lib` directories to `LD_LIBRARY_PATH` while preserving its existing value. This option is ignored on macOS:

```nix
# Example for a manually installed ReaImGui binary
programs.reaper.packages = with pkgs; [
  freetype
  libpng
  zlib
  fontconfig
  libepoxy
  gtk3
  cairo
  glib
];
```

This option makes the libraries available to REAPER and its child processes; it does not add their executables to `PATH`. Prefer packages with compatible versions for the extension, since forcing a library search path can expose ABI incompatibilities.

On macOS, the managed package provides `REAPER Managed.app` with its own bundle identifier and the base app's resources. Its launcher selects the managed `reaper.ini`, just like the CLI wrapper; an explicit `-cfgfile` overrides that default. Expose this bundle through Home Manager or nix-darwin's application integration to launch the managed configuration from Spotlight. The base app bundle is left unchanged.

## ReaPack example

[![REAPER's ReaPack package browser alongside Nix repository and package declarations](docs/assets/sc6.png)](docs/assets/sc6.png)

_Community scripts and extensions, with their repositories declared in Nix._

Repositories and packages are declared independently. A package is identified by the repository name, category, and package name from the repository index:

```nix
programs.reaper.extensions.reapack = {
  enable = true;

  repositories = [
    {
      name = "Bird-Bird";
      url = "https://github.com/Bird-Bird/ReaScript_Testing/raw/main/index.xml";
    }
    {
      name = "reaper-keys";
      url = "https://raw.githubusercontent.com/gwatcha/reaper-keys/master/index.xml";
    }
  ];

  packagesByRepository = {
    "Bird-Bird"."Global Sampler" = ["BirdBird_Global Sampler.lua"];
    "reaper-keys".Scripts = ["install-reaper-keys.lua"];
    "ReaTeam Scripts"."MIDI Editor" = [
      "js_Mouse editing - Draw ramp.lua"
      "js_Mouse editing - Multi tool.lua"
    ];
  };

  synchronizeOnActivation = true;
};
```

ReaTeam Scripts is enabled by default. Declare custom indexes once in `repositories`, then use their exact names in `packagesByRepository`. You can also use `packages` alongside it for specific versions, pins or prereleases. ReaPack applies both declarations together when REAPER starts. See [docs/reapack.md](docs/reapack.md) for package identity, repository settings, pins, and troubleshooting.

## Themes and assets

<table>
  <tr>
    <td width="50%"><a href="docs/assets/sc1.png"><img src="docs/assets/sc1.png" alt="REAPER arrangement with colorful guitar tracks, drums, and inline effects"></a><br><sub>Track colors and inline effects</sub></td>
    <td width="50%"><a href="docs/assets/sc2.png"><img src="docs/assets/sc2.png" alt="REAPER with ReaComp, Dragonfly Early Reflections, Neural Amp Modeler, and the virtual MIDI keyboard"></a><br><sub>Effects and instruments in the session</sub></td>
  </tr>
  <tr>
    <td width="50%"><a href="docs/assets/sc3.png"><img src="docs/assets/sc3.png" alt="paRt theme with mint accents and a docked piano roll"></a><br><sub>paRt with a docked MIDI editor</sub></td>
    <td width="50%"><a href="docs/assets/sc5.png"><img src="docs/assets/sc5.png" alt="Imperial theme with a console-style mixer and Pianoteq 9 open"></a><br><sub>Imperial with Pianoteq</sub></td>
  </tr>
</table>

Theme packages can install more than a color theme: they may also provide scripts, fonts, and other resource files. The lower-level `colorThemes` option accepts individual theme files from any Nix path-producing expression, while `packages` accepts standardized theme derivations.

```nix
{ inputs, pkgs, ... }:
{
  programs.reaper = {
    theme = {
      active = "Reapertips Theme.ReaperThemeZip";
      packages = [
        inputs.reaper-flake.packages.${pkgs.system}.reapertips-theme
        inputs.reaper-flake.packages.${pkgs.system}.smooth6-theme
        inputs.reaper-flake.packages.${pkgs.system}.part-theme
        inputs.reaper-flake.packages.${pkgs.system}.reark-theme
        inputs.reaper-flake.packages.${pkgs.system}.imperial-theme
        inputs.reaper-flake.packages.${pkgs.system}.xraym-analog-theme
        inputs.reaper-flake.packages.${pkgs.system}.reaclassical-theme
      ];
      colorThemes = [./themes/MyTheme.ReaperThemeZip];
    };

    # Linux SWELL UI colors. This does not affect macOS's native UI.
    swell.colortheme = {
      enable = true;
      preset = inputs.reaper-flake.packages.${pkgs.system}.reapertips-theme;
    };
  };
}
```

`theme.active`, `theme.colorThemes`, and theme-package resources are cross-platform: they manage REAPER themes, scripts, fonts, and other files in the selected REAPER resource path. `swell.colortheme` is different: it generates a `libSwell.colortheme` resource for REAPER's Linux SWELL UI and is effective on Linux, including the native-Wayland SWELL. macOS uses REAPER's native UI path, so this option is accepted for shared configurations but does not change macOS UI colors. Theme packages may still contain SWELL color-theme files; those files are ignored by macOS.

Set `swell.colortheme.preset` to a theme package to select that package's declared SWELL colortheme. Theme packages without a SWELL colortheme cannot be used as a SWELL preset. This selection is deterministic even when multiple theme packages are installed. The built-in `"stylix"` preset remains available, and `settings` can override generated or packaged colorthemes.

In addition to the SWELL palette bundled with Reapertips, the flake packages the community-made [ReaLinux dark and light palettes](https://stash.reaper.fm/theme/2802/ReaLinuxThemes.zip).

For example:

```nix
programs.reaper.swell.colortheme = {
  enable = true;
  preset = inputs.reaper-flake.packages.${pkgs.system}.realinux-dark-swell-theme;
};
```

## Packages

| Package             | Version  | Description                                         |
| ------------------- | -------- | --------------------------------------------------- |
| `reaper`            | 7.86     | REAPER                                              |
| `reapack` (patched) | 1.2.6    | ReaPack with the managed-package API                |
| `sws`               | 2.14.0.7 | SWS/S&M Extension                                   |
| `reaimgui`          | 0.10.0.5 | ReaImGui extension, bindings, demo and reference     |
| `reaimgui-wayland` | Locked ReaImGui PR #39 head | Experimental ReaImGui with Wayland and GDK backends for Linux |
| `js-reascriptapi`   | 1.310    | js_ReaScriptAPI extension                           |
| `swell-wayland`     | Locked WDL PR #40 merge | Experimental native-Wayland SWELL library for Linux (upstream WDL + PR #40) |

The flake’s package outputs target `x86_64-linux`, `aarch64-linux`, `x86_64-darwin`, and `aarch64-darwin` where the upstream package supports them. REAPER is proprietary software; enable unfree packages in the Nixpkgs configuration used to build it.

### Native Wayland SWELL

Enable the experimental native Wayland UI on Linux, with Xwayland support for X11 plugins:

```nix
programs.reaper.experimental.swell-wayland.enable = true;
```

The `wdl` input pins upstream WDL with [PR #40](https://github.com/justinfrankel/WDL/pull/40)
via `pull/40/merge`. Update and build from this repository:

```sh
nix flake update wdl
nix build .#swell-wayland
```

### Native Wayland ReaImGui

On Linux, use the experimental [ReaImGui PR #39](https://codeberg.org/cfillion/reaimgui/pulls/39)
with Wayland SWELL:

```nix
programs.reaper = {
  extensions.reaimgui.enable = true;
  experimental.swell-wayland.enable = true;
  experimental.reaimgui-wayland.enable = true;
};
```

The ReaImGui switch selects the bundled build independently of SWELL. It leaves
the extension disabled unless you enable it, and an explicit
`extensions.reaimgui.package` takes precedence. The PR detects the Wayland
backend at runtime and falls back to GDK on X11. The stable package remains
the default and macOS ignores the switch.

The `reaimgui-wayland` input pins the PR head. The package includes a shutdown
fix for quitting REAPER with an ImGui window still open. To update and build it:

```sh
nix flake update reaimgui-wayland
nix build .#reaimgui-wayland
```

### Theme packages

| Themes                       | Version    | Included themes and resources                        |
| ---------------------------- | ---------- | ---------------------------------------------------- |
| `reapertips-theme`           | 1.90       | Reapertips variants, fonts, and Linux SWELL colors   |
| `smooth6-theme`              | 2.1        | Smooth 6 variants, theme adjuster, and fonts         |
| `part-theme`                 | 1.3.2      | paRt dark/dimmed/light variants and theme adjuster   |
| `reark-theme`                | 6.73b      | reARK standard plus left/right TCP FX variants       |
| `imperial-theme`             | 2012-12-01 | White Tie Imperial for large, mixer-focused displays |
| `xraym-analog-theme`         | 2.5.7      | X-Raym Analog standard theme and dark color variant  |
| `reaclassical-theme`         | 26.8.1     | Four GPL themes for classical and acoustic workflows |
| `realinux-dark-swell-theme`  | 2022-02-22 | Dark Linux menus, dialogs, and native controls       |
| `realinux-light-swell-theme` | 2022-02-22 | Light Linux menus, dialogs, and native controls      |

## Configuration model

By default, REAPER uses the isolated resource directory `~/.config/reaper-flake` instead of modifying an existing `~/.config/REAPER` installation. Change it with `programs.reaper.configPath` when desired.

Activation merges declared values into REAPER’s mutable files. Previous Nix-managed values are recorded under `<configPath>/.nix-managed/`, allowing the module to clean up values removed from the Nix configuration without replacing unrelated user settings. This state directory should be persisted when using impermanence or another ephemeral-home setup.

Activation fails if REAPER is running. `programs.reaper.activation.allowRunning = true` bypasses that guard, but is unsafe: closing REAPER afterward can write its old in-memory configuration over values just activated by Home Manager.

## Further Documentation

- [Modular example flake](docs/example/README.md)
- [Preferences and INI internals](docs/internal.md)
- [Actions and shortcuts](docs/actions.md)
- [Menus and toolbars](docs/menus.md)
- [Transport controls](docs/transport.md)
- [Layouts and docks](docs/layout.md)
- [Generated preference options](docs/preferences.md)
- [ReaPack](docs/reapack.md)

## Option coverage

[![REAPER option coverage overview showing supported and partially supported preferences and context-menu settings](docs/assets/status.png)](docs/assets/status.png)

Browse the [generated preference reference](docs/preferences.md) for option
names and defaults, or open the [full options diagram](docs/assets/options.svg).

## Known issues

- The individual ReaPack package feature requires the patched ReaPack package supplied by this flake. Replacing it with an unmodified upstream binary removes the managed-package API.
- ReaPack package changes are queued during activation and take effect when REAPER next starts.
- MIDI control-surface device indexes are native zero-based indexes; they are not stable across all hardware or desktop-session changes.
- REAPER must be closed during activation unless the safety guard is explicitly overridden.

## Why this exists

REAPER stores much of its configuration in readable INI and line-oriented files, but those files also contain mutable application state. A complete-file symlink would make normal REAPER use awkward and could overwrite state unexpectedly. reaper-flake therefore generates a narrowly scoped payload and applies only the declared values during Home Manager activation.

# Inspirations

- [plasma-manager](https://github.com/nix-community/plasma-manager)
- [audio.nix](https://github.com/polygon/audio.nix)
