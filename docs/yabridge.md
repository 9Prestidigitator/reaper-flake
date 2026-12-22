# Windows plugins with yabridge

Yabridge runs only on `x86_64-linux`. On ARM Linux and both macOS targets, Home Manager silently ignores yabridge settings, including prefix initialization and REAPER search paths. You can share a single configuration across these platforms.

Importing `reaper-flake.homeModules.reaper` gives you the following shortcut.

```nix
programs.reaper = {
  enable = true;
  yabridge.enable = true;
};
```

By default, Home Manager installs Wine, yabridge and yabridgectl into your user profile. Other native DAWs such as Bitwig can scan the same wrappers. Sandboxed DAWs also need access to your profile, prefixes and plugin directories. Other users' profiles are unaffected.

To use yabridge independently, import only the standalone module.

```nix
{ inputs, ... }: {
  imports = [ inputs.reaper-flake.homeModules.yabridge ];
  programs.yabridge.enable = true;
}
```

The REAPER module aliases every `programs.reaper.yabridge` option to `programs.yabridge`. Configure one namespace. The flake also exports `homeModules.default` (REAPER) and the same modules under `homeManagerModules`.

## First sync

Close your DAWs before switching builds. Install your 64-bit Windows plugins in a Wine prefix. The default prefix is `~/.wine`. Activation checks these directories under `drive_c/Program Files`.

- `VstPlugins` and `Steinberg/VstPlugins`
- `Common Files/VST2`, `Common Files/VST3` and `Common Files/CLAP`

Only existing directories are registered. If an installer creates a new directory after activation, activate again to register it. For new plugins in already registered directories, run the following commands, then rescan in your DAW.

```sh
yabridgectl list
yabridgectl sync
yabridgectl status
```

With the default centralized layout, wrappers live under `~/.vst/yabridge`, `~/.vst3/yabridge` and `~/.clap/yabridge`. REAPER scans their parents by default. Disabling its VST or CLAP `enableUserPaths` option adds just the corresponding bridge directories. The installed CLI clears `LXVST_PATH`, `VST_PATH`, `VST3_PATH` and `CLAP_PATH` for its own process to avoid writing to profile or store paths. Check for stale copies if you previously synced to other locations. Existing explicit yabridgectl overrides such as a custom bridge home or inline VST2 layout still apply.

## Choose a build

| `variant` | Bridge | CLI | Contents |
| --- | --- | --- | --- |
| `"git"` (default) | `yabridge-git` | `yabridgectl-git` | [Pinned master](https://github.com/robbert-vdh/yabridge/commit/7529c2d67330f7507649e903ce90782b58153a95) with Wine Staging |
| `"stable"` | `yabridge` | `yabridgectl` | Flake-pinned nixpkgs release with its matching Wine |
| `"experimental"` | `yabridge-experimental` | `yabridgectl-experimental` | Master plus [REAPER gain reduction](https://github.com/robbert-vdh/yabridge/pull/527), [KWin repaint](https://github.com/robbert-vdh/yabridge/pull/526) and [VST3 resize deadlock](https://github.com/robbert-vdh/yabridge/pull/548) fixes |
| `"ara"` | `yabridge-ara` | `yabridgectl-ara` | Master plus [experimental ARA2 support](https://github.com/robbert-vdh/yabridge/pull/500) and the ARA API headers |

The master-based variants share the same Rust CLI. Their patches affect only the C++ bridge. Treat ARA as experimental and test project save and recall on a copy. These builds disable the 32-bit plugin host.

```nix
programs.yabridge = {
  enable = true;
  variant = "git";
  pullRequests = [ 527 548 ];
  # extraPatches = [ ./my-bridge-fix.patch ];
};
```

`pullRequests` adds [pinned diffs](../packages/yabridge/prs.nix) after the variant's patches, removing duplicates. Available numbers include 500, 526, 527 and 548 above, plus 509 (thread priority), 532 (mouse events), 533 (repainting), 534 (host recovery, adapted for master), 538 (modal loops) and 544 (JUCE menus). Patches can overlap. Start with a small set and rebuild after changes. `extraPatches` runs last. Both options require a master-based variant.

For custom builds, override `package` and `ctlPackage` together with compatible derivations. Set `wine.package` to a Wine build with development tools to change the loader and build dependencies. Changing Wine may update prefixes on first use. Back them up before switching. Avoid adding another Wine package with conflicting binaries to the same profile.

## Manage Wine separately

If NixOS or another Home Manager module already installs Wine, set `wine.install = false` to keep this module from adding Wine to `home.packages`.

```nix
programs.reaper.yabridge = {
  enable = true;
  wine.install = false;
  wine.package = pkgs.wineWow64Packages.staging;
};
```

The default is `true`. Either way, the bridge, CLI and prefix initialization use `wine.package` directly, so Wine remains a Nix store dependency. Choose the same Wine derivation you use for installing plugins. The standalone option is `programs.yabridge.wine.install`.

## Prefixes and settings

For one prefix use `wine.prefix = "${config.home.homeDirectory}/.wine-audio";` and optionally `wine.initialize = true;`. For several, `prefixes` replaces the default prefix. Each entry inherits the top-level `pluginPaths` unless overridden. Relative paths start at the prefix root. Absolute paths are used directly.

```nix
{ config, ... }: {
  programs.yabridge = {
    enable = true;
    variant = "experimental";
    prefixes = {
      general = {
        path = "${config.home.homeDirectory}/.wine-audio";
        initialize = true;
      };
      instruments = {
        path = "${config.home.homeDirectory}/.wine-instruments";
        pluginPaths = [
          "drive_c/Audio/VST2"
          "drive_c/Program Files/Common Files/VST3"
        ];
      };
    };
    settings = {
      "FabFilter*.vst3".group = "fabfilter";
      "*".disable_pipes = false;
    };
    settingsOrder = [ "FabFilter*.vst3" ];
    sync = {
      enable = true;
      force = false;
      prune = false;
    };
  };
}
```

Initialization defaults to off. When enabled, activation uses `wineboot -i` for an absent or empty prefix, suppressing Mono and Gecko installers for that invocation. Existing prefixes with `system.reg` are left alone. Initialization may need a graphical session. Install plugins and any runtime dependencies separately. Use `WINEPREFIX="$HOME/.wine-audio" wine setup.exe` for a specific installer. Avoid exporting `WINEPREFIX` globally because yabridge detects each plugin's prefix from its location.

Nonempty `settings` creates a `yabridge.toml` in each wrapper directory. Move any existing files aside before enabling this. The [first matching rule wins](https://github.com/robbert-vdh/yabridge/blob/master/README.md#configuration). Patterns listed in `settingsOrder` come first, followed by remaining patterns alphabetically with `*` last. An empty settings set leaves these files unmanaged.

## Activation and cleanup

The module records directories it added in `$XDG_STATE_HOME/yabridge/managed.json`. Removing one from the declaration unregisters it on the next enabled activation. Manually registered directories remain registered. With `sync.enable = false`, activation still manages registrations and prefixes. Run the CLI to sync when ready. Automatic sync uses `--no-verify` to avoid starting Wine during ordinary activation.

`sync.force` rewrites unchanged wrappers. **`sync.prune` applies to the entire yabridgectl registry**, including manual entries. It can delete orphaned wrappers. The module skips pruning if any registered directory is missing. Disabling the module leaves registrations, prefixes and generated wrappers on disk. To unregister managed paths first, set `prefixes = {};` and `pluginPaths = [];` while enabled, activate, review `yabridgectl status` and optionally run `yabridgectl sync --prune`.

## Verification

```sh
nix build --no-link .#yabridge-git .#yabridgectl-git
nix build --no-link .#yabridge-experimental .#yabridge-ara
nix build --no-link -L .#checks.x86_64-linux.yabridge
```

The integration check compiles Windows discovery fixtures and exercises real yabridgectl registration, sync and pruning in an isolated home. Plugin audio processing, GUI behavior and ARA project recall require separate runtime tests.
