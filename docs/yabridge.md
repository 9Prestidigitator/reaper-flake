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

For an existing Wine installation and a named prefix, see the [optional REAPER example](example/yabridge.nix). It enables pruning, so review [activation and cleanup](#activation-and-cleanup) before importing it.

## Option reference

Use these names under either `programs.reaper.yabridge` or `programs.yabridge`. Defaults come from the [Home Manager module](../modules/yabridge/default.nix).

| Option | Default | Effect |
| --- | --- | --- |
| `enable` | `false` | Install the bridge and CLI for this user and manage plugin registrations. |
| `variant` | `"git"` | Select [git, stable, experimental or ara](#choose-a-build). |
| `package` | Variant's bridge | Override the bridge derivation. |
| `ctlPackage` | Variant's CLI | Override the matching yabridgectl derivation. |
| `pullRequests` | `[]` | Add [pinned upstream patches](#upstream-patches) by number. |
| `extraPatches` | `[]` | Apply additional patch files after the selected PRs. |
| `wine.install` | `true` | Add Wine to the user profile. [Disable this](#manage-wine-separately) if you install it elsewhere. |
| `wine.package` | `wineWow64Packages.staging`, or `wineWow64Packages.yabridge` for stable | Choose the Wine build used across all prefixes. |
| `wine.prefix` | `${config.home.homeDirectory}/.wine` | Set the absolute prefix path when no named prefixes are defined. |
| `wine.initialize` | `false` | Initialize the default prefix if absent or empty. |
| `wine.winetricks` | `[]` | Install [Winetricks dependencies](#winetricks-dependencies) in the default prefix when no named prefixes are configured. |
| `managePluginPathsExclusively` | `false` | [Unregister undeclared directories](#exclusive-plugin-directories) during activation, including paths added manually. |
| `pluginPaths` | [Five standard directories](#first-sync) | Register these directories for each prefix, including paths that do not exist yet. |
| `prefixes` | `{}` | A nonempty set of named prefixes replaces the single default prefix. |
| `prefixes.<name>.path` | Required | Set the absolute path for this prefix. |
| `prefixes.<name>.initialize` | `false` | Initialize this prefix independently of `wine.initialize`. |
| `prefixes.<name>.winetricks` | `[]` | Install an ordered list of Winetricks verbs in this prefix. |
| `prefixes.<name>.pluginPaths` | Inherits `pluginPaths` | Replace the inherited list for this prefix. Use `[]` to declare no directories. |
| `runner.enable` | `true` | Install [yabridge-run](#run-windows-installers) and completions for Bash, Zsh and Fish. |
| `runner.autoSync` | `false` | Discover and sync plugins after an EXE, MSI or CMD exits successfully. |
| `runner.winetricks.enable` | `false` | Make Winetricks available through the runner. |
| `runner.desktop.enable` | `false` | Install a graphical prefix picker and an Open With entry for local EXE, MSI and CMD files. |
| `sync.enable` | `true` | Sync all registered directories during Home Manager activation. |
| `sync.force` | `false` | Recreate unchanged wrappers during automatic sync. |
| `sync.prune` | `false` | Remove verified orphaned centralized wrappers after automatic sync. |
| `settings` | `{}` | Map plugin patterns to [TOML settings](#prefixes-and-settings) shared across plugin formats. |
| `settingsOrder` | `[]` | List patterns to match first. Remaining rules sort alphabetically with `*` last. |

## Run Windows installers

After activation, use `yabridge-run list` to see the configured names and paths. The runner calls the selected `wine.package` even with `wine.install = false`. It sets `WINEPREFIX` only for the selected command. With no named prefixes, use `default` for `wine.prefix`.

For example, the [optional module](example/yabridge.nix) calls its prefix `general`. Check its status and initialize it if necessary. The CLI refuses to run installers in an uninitialized prefix. Explicit `init` works even when automatic initialization is disabled. It preserves existing prefixes and refuses to initialize a nonempty directory without a Wine registry.

```sh
yabridge-run list
yabridge-run general status
yabridge-run general init
yabridge-run general --sync "$HOME/Downloads/Plugin Setup.exe"
yabridge-run general --sync "$HOME/Downloads/Plugin Suite.msi" /quiet
yabridge-run general --sync "$HOME/Downloads/Install Plugins.cmd" /quiet
```

Place `--sync` or `--no-sync` **before** the filename. Arguments after the filename go directly to the program. The runner opens EXEs with Wine and converts MSI paths to Windows paths for `msiexec /i`. CMD scripts run through Wine’s `cmd.exe` from the script’s directory so relative paths work. CMD filenames and arguments cannot contain double quotes or line breaks. Only run installers and scripts you trust. Wine prefixes do not sandbox Windows software.

With `--sync`, a successful exit registers any missing declarations for the selected prefix, then runs `yabridgectl sync --no-verify` across the shared registry. Runner sync never unregisters paths, forces updates or prunes wrappers. It works independently of the [activation sync options](#activation-and-cleanup). If a launcher exits before its child installer finishes, run `yabridge-run general sync` after installation. Rescan in your DAW to see new plugins.

| Command after `yabridge-run general` | Action |
| --- | --- |
| `status` | Show the prefix, Wine executable, initialization state and configured directories. |
| `init` | Initialize a missing or empty prefix. |
| `sync` | Discover plugin directories and sync without running an installer. |
| `winecfg`, `regedit`, `explorer` | Open Wine configuration, Registry Editor or Explorer. |
| `winetricks` | Run the optional Winetricks utility with any additional arguments. |
| `shell` | Start your shell with this prefix and Wine tools on the path. Use `exit` to leave. |
| `stop` | Stop the Wine server for this prefix. Save work first because this terminates all Wine processes in the prefix, including running plugins. |

Enable optional features in either module namespace.

```nix
programs.reaper.yabridge.runner = {
  autoSync = true;
  winetricks.enable = true;
  desktop.enable = true;
};
```

`autoSync` applies to every successful EXE, MSI or CMD invocation. Use `--no-sync` to skip one. For a utility such as Winetricks, use `--sync` explicitly if needed. The desktop option adds **Run Windows Installer with yabridge** to the application menu and file manager's Open With choices. Select a file and prefix, then confirm initialization if needed. The desktop launcher uses the same automatic sync setting.

## First sync

Close your DAWs before switching builds. Install your 64-bit Windows plugins in a Wine prefix. The default prefix is `~/.wine`. Activation checks these directories under `drive_c/Program Files`.

- `VstPlugins` and `Steinberg/VstPlugins`
- `Common Files/VST2`, `Common Files/VST3` and `Common Files/CLAP`

Activation writes the declared paths directly to `plugin_dirs` in `$XDG_CONFIG_HOME/yabridgectl/config.toml` (normally `~/.config/yabridgectl/config.toml`). It preserves unrelated settings such as `blacklist`, `vst2_location` and `no_verify`. The file stays writable by yabridgectl.

All declared paths are registered even before an installer creates them. The module does not create empty plugin directories. For example, declaring five directories under each of `Program Files` and `Program Files (x86)` registers ten distinct paths even if only one exists. This does not enable 32-bit plugins.

Compare `yabridgectl list` (registered paths) with `yabridge-run general status` (which paths exist for the named prefix). After installing plugins into a declared directory, run the following commands and rescan in your DAW. No Home Manager rebuild is needed.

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

## Upstream patches

`pullRequests` adds [pinned diffs](../packages/yabridge/prs.nix) after the variant's patches, removing duplicates. For example, `variant = "experimental";` with `pullRequests = [ 544 ];` applies 527, 526, 548 and 544. Custom `extraPatches` run last. Both options require a master-based variant.

The table describes each patch's intended behavior. Test changes individually, especially when two patches affect the same window or event handling code. A successful build alone cannot establish compatibility with a specific plugin.

| PR | Included in | What changes |
| --- | --- | --- |
| [#527](https://github.com/robbert-vdh/yabridge/pull/527) | Experimental | When a VST2 plugin reports no gain reduction support, yabridge answers REAPER's per-block query locally. This avoids waiting on Wine's GUI thread during playback. Supported queries still reach the plugin. |
| [#526](https://github.com/robbert-vdh/yabridge/pull/526) | Experimental | Triggers a repaint when an embedded editor first opens under KWin. Targets blank windows that stay empty until the first click. |
| [#548](https://github.com/robbert-vdh/yabridge/pull/548) | Experimental | Changes how VST3 resize requests are scheduled during plugin restart and setup so the DAW and Wine host can avoid waiting on each other. |
| [#500](https://github.com/robbert-vdh/yabridge/pull/500) | ARA | Enables experimental ARA2 support for VST3 plugins, including access to audio outside the current playback block. Check edits, save and reopen a copy of the project before relying on it. |
| [#509](https://github.com/robbert-vdh/yabridge/pull/509) | Optional | Adds `YABRIDGE_FALLBACK_RT_PRIORITY` for the Wine audio thread before it learns the DAW's priority. The fallback stays at `SCHED_FIFO` priority 5 unless you set the variable. |
| [#532](https://github.com/robbert-vdh/yabridge/pull/532) | Optional | Combines queued mouse moves and prioritizes timers so displays such as Serum 2's wavetable can keep redrawing during fast knob drags. |
| [#533](https://github.com/robbert-vdh/yabridge/pull/533) | Optional | Requests several repaints after opening or resizing an editor. Targets partly black FabFilter windows after fractional scaling, distinct from the initial KWin repaint in #526. |
| [#534](https://github.com/robbert-vdh/yabridge/pull/534) | Optional | Tries to keep the DAW running if a Wine plugin host dies. The affected instance can output silence and be removed. The flake adapts this patch to pinned master. |
| [#538](https://github.com/robbert-vdh/yabridge/pull/538) | Optional | Lets a plugin process state, focus and sizing requests while a dialog or menu is open. Targets hangs when REAPER needs a response before the dialog can close. |
| [#544](https://github.com/robbert-vdh/yabridge/pull/544) | Optional | Keeps the window manager from taking over JUCE popup windows. Targets dropdowns that close immediately in plugins such as EZdrummer 3. |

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

Setting `wine.install = false;` leaves prefix initialization, directory registration and sync unchanged. In the [named prefix example](example/yabridge.nix), activation scans existing directories and syncs the registry even if `~/.wine-audio` is absent. To create that prefix automatically, add `prefixes.general.initialize = true;`. To skip automatic wrapper updates and pruning, set `sync.enable = false;`.

## Winetricks dependencies

Declare the dependencies each prefix needs. For example, to install fonts and a Visual C++ runtime in a dedicated audio prefix, use

```nix
programs.reaper.yabridge = {
  enable = true;
  wine.install = false;
  prefixes.general = {
    path = "${config.home.homeDirectory}/.wine-audio";
    initialize = true;
    winetricks = [ "corefonts" "vcrun2022" ];
  };
};
```

For the single default prefix, use `wine.winetricks = [ "corefonts" ];`. Named prefixes each have their own list. Use individual package or DLL verb names without command-line flags.

Activation uses the configured Wine and supplies Winetricks internally, even with the runner and sync disabled. It checks each prefix’s `winetricks.log` and runs missing verbs in order with `-q` before plugin registration. A missing prefix requires `initialize = true;` or manual initialization. An empty list does nothing. Removing a declaration leaves installed files in place.

Installers may download files, require a graphical session or prompt for a license. A failed command stops activation. The next activation retries verbs absent from the log. The log records installation history and cannot detect damaged files. Home Manager rollbacks leave changes inside the prefix in place.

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

Initialization defaults to off. When enabled, activation uses `wineboot -i` for an absent or empty prefix, suppressing Mono and Gecko installers for that invocation. Existing prefixes with `system.reg` are left alone. Initialization may need a graphical session. Install plugins and any runtime dependencies separately. Use `yabridge-run general setup.exe` for the named prefix above. Avoid exporting `WINEPREFIX` globally because yabridge detects each plugin's prefix from its location.

Nonempty `settings` creates a `yabridge.toml` in each wrapper directory. Move any existing files aside before enabling this. The [first matching rule wins](https://github.com/robbert-vdh/yabridge/blob/master/README.md#configuration). Patterns listed in `settingsOrder` come first, followed by remaining patterns alphabetically with `*` last. An empty settings set leaves these files unmanaged.

## Exclusive plugin directories

If the same plugin exists in two Wine prefixes, both copies can compete for one Linux wrapper. Use `yabridgectl list` to check for old registrations. If you want Nix to control the entire registry, include every directory you still need across all DAWs, then enable exclusive management.

```nix
programs.reaper.yabridge = {
  enable = true;
  managePluginPathsExclusively = true;
  prefixes.general.path = "${config.home.homeDirectory}/.wine-audio";
  sync.prune = false;
};
```

On activation, the module unregisters every path outside the combined `pluginPaths` of all configured prefixes. It registers the full declared set, including absent directories. An empty combined list unregisters **all** directories. This does not delete Wine prefixes, Windows plugins or blacklist entries. Declaring two copies of the same plugin can still cause a conflict.

Registration changes apply even with `sync.enable = false`. Sync updates wrappers to point at the remaining plugins. Only `sync.prune = true` removes orphaned wrappers. For the first switch, leave pruning off and check `yabridgectl list` and `yabridgectl status` before enabling it. If REAPER cached a failed scan, retry failed plugins in its VST preferences.

`yabridge-run` never unregisters directories. Manual additions remain until the next exclusive activation. Turning the option off preserves future manual registrations but does not restore removed ones.

## Activation and cleanup

Activation first handles prefix initialization and directory registration. It records directories it added in `$XDG_STATE_HOME/yabridge/managed.json`. Removing a managed directory from your declaration unregisters it on the next enabled activation. By default, paths you registered manually stay registered. [Exclusive management](#exclusive-plugin-directories) changes this behavior.

**Sync is a separate step.** It creates Linux wrappers for Windows plugins and updates outdated wrappers. It runs once per activation, with no background watcher. After installing a plugin in an already registered directory, run `yabridgectl sync` or activate again, then rescan in your DAW.

| Configuration | Automatic action |
| --- | --- |
| `sync.enable = false;` | Skip wrapper changes. Prefix initialization and registration still run. The force and prune options have no effect. |
| Default settings | Run `yabridgectl sync --no-verify`. Skip unchanged wrappers and report leftovers. |
| `sync.force = true;` | Add `--force` to rewrite even unchanged wrappers. This can trigger unnecessary DAW rescans. |
| `sync.prune = true;` | Remove verified centralized wrappers after a successful sync, for example after uninstalling a plugin or unregistering its directory. |

You can combine force and prune. These settings apply only to activation. For a one-time repair, run `yabridgectl sync --force` without changing your configuration. Automatic sync skips post-installation compatibility checks to avoid starting Wine for verification. Run `yabridgectl sync` manually to request the usual checks.

**Pruning affects every DAW that uses the same wrappers**, including plugins from manually registered paths. Both activation and the Home Manager version of `yabridgectl sync --prune` (or `-p`) run a normal sync first. After success, the module checks only `~/.vst/yabridge`, `~/.vst3/yabridge` and `~/.clap/yabridge`. It removes a wrapper only when its binary matches the configured yabridge chainloader byte for byte and its Windows symlink points to a missing plugin in an available registered directory or to a directory the module unregistered.

Cleanup preserves source files, inline wrappers, unrelated files and extra VST3 bundle contents. Wrappers from older versions or with missing links may need manual review. Upstream may still report leftovers that the module deliberately keeps. **Standalone yabridgectl packages retain upstream pruning behavior** and can delete unrelated files in plugin directories.

The module tracks newly declared directories in `$XDG_STATE_HOME/yabridge/pending.json` and symlink targets and removed registrations in `sources.json`. Never-created directories allow cleanup elsewhere. A previously available registered directory or tracked symlink going missing blocks pruning. An offline drive can still appear as an empty directory, so leave pruning off when storage may be unavailable. Run `yabridgectl sync` without `--prune` to review reported leftovers first.

Disabling the module leaves registrations, prefixes and generated wrappers on disk. To unregister only module-managed directories first, set `managePluginPathsExclusively = false;`, `prefixes = {};`, `pluginPaths = [];` and `sync.prune = false;` while enabled. Activate, review `yabridgectl status` and optionally run `yabridgectl sync --prune` before disabling the module.

## Verification

```sh
nix build --no-link .#yabridge-git .#yabridgectl-git
nix build --no-link .#yabridge-experimental .#yabridge-ara
nix build --no-link -L .#checks.x86_64-linux.yabridge
```

The integration check compiles Windows discovery fixtures and exercises real yabridgectl registration, sync and pruning in an isolated home. Plugin audio processing, GUI behavior and ARA project recall require separate runtime tests.
