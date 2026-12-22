# Windows plugins with yabridge

REAPER works independently of [yabridge-flake](https://github.com/9Prestidigitator/yabridge-flake). Skip this page if you only use native plugins. Neither flake depends on the other.

## Quick start

Add the following input to your own flake alongside `reaper-flake` if you want to manage Windows plugins.

```nix
inputs.yabridge-flake = {
  url = "github:9Prestidigitator/yabridge-flake";
  inputs.nixpkgs.follows = "nixpkgs";
};
```

In your Home Manager configuration, import both modules. This example uses `inputs` from your flake's outputs function.

```nix
modules = [
  inputs.reaper-flake.homeModules.reaper
  inputs.yabridge-flake.homeModules.default
  {
    programs.reaper.enable = true;
    programs.yabridge.enable = true;
  }
];
```

With standard user search paths enabled, REAPER already scans the parent directories of yabridge wrappers. Both flakes can be updated independently. Yabridge settings are ignored on ARM Linux and macOS.

## Migrating an existing configuration

If you previously used `programs.reaper.yabridge`, add **both** `inputs.yabridge-flake.homeModules.default` and `inputs.reaper-flake.homeModules.yabridge` alongside your existing REAPER import. The second module provides compatibility aliases and the automatic search paths described below. Keep your prefix declarations unchanged.

```nix
modules = [
  inputs.reaper-flake.homeModules.reaper
  inputs.yabridge-flake.homeModules.default
  inputs.reaper-flake.homeModules.yabridge
  ({ config, ... }: {
    programs.reaper = {
      enable = true;
      yabridge = {
        enable = true;
        prefixes.general = {
          path = "${config.home.homeDirectory}/.wine-audio";
          initialize = true;
        };
      };
    };
  })
];
```

If you previously used `reaper-flake.homeModules.yabridge` alone, replace it with `yabridge-flake.homeModules.default`. Only import the compatibility module alongside REAPER and the standalone provider.

This uses pinned master and adds Wine to your profile. Set `wine.install = false;` if you install Wine separately. The bridge and prefix tools still use `wine.package`. See the [example configuration](example/yabridge.nix) for an existing prefix. Review its pruning setting before enabling it.

## Run Windows installers

Close REAPER before changing plugins. After activation, check the prefix and install a plugin.

```sh
yabridge-run general status
yabridge-run general --sync "$HOME/Downloads/Setup.exe"
yabridgectl status
```

If you have no named prefixes, use `default` instead of `general`. See the [runner guide](https://github.com/9Prestidigitator/yabridge-flake/blob/main/docs/yabridge.md#run-windows-installers) for MSI, CMD and desktop integration.

## REAPER search paths

Rescan plugins in REAPER after syncing. With the default centralized layout, REAPER scans the parent directories of the wrappers. If you disable user paths, the integration adds only the corresponding yabridge directories.

| Disabled option under `programs.reaper.preferences.plugIns` | Added search paths |
| --- | --- |
| `vst.enableUserPaths` | `~/.vst/yabridge` and `~/.vst3/yabridge` |
| `clap.enableUserPaths` | `~/.clap/yabridge` |

If a plugin is missing, compare `yabridge-run general status` with `yabridgectl list` and `yabridgectl status`. After correcting paths, sync again and retry failed scans in REAPER's VST preferences.

## Option reference

The [standalone option reference](https://github.com/9Prestidigitator/yabridge-flake/blob/main/docs/yabridge.md#option-reference) uses `programs.yabridge`. The optional compatibility module [aliases those options](../modules/yabridge/reaper.nix) under `programs.reaper.yabridge`. Configure one namespace. Both work with the optional search path integration.

- [Wine prefixes and plugin settings](https://github.com/9Prestidigitator/yabridge-flake/blob/main/docs/yabridge.md#prefixes-and-settings)
- [Per-prefix Winetricks dependencies](https://github.com/9Prestidigitator/yabridge-flake/blob/main/docs/yabridge.md#winetricks-dependencies)
- [Build variants and upstream patches](https://github.com/9Prestidigitator/yabridge-flake/blob/main/docs/yabridge.md#choose-a-build)

## Activation and cleanup

The registry in `~/.config/yabridgectl/config.toml` and the generated wrappers are shared by DAWs, even when you use a separate REAPER resource directory. Pruning defaults to off. Review [registration and cleanup](https://github.com/9Prestidigitator/yabridge-flake/blob/main/docs/yabridge.md#activation-and-cleanup) before enabling `sync.prune` or `managePluginPathsExclusively`. Standalone CLI packages retain upstream pruning behavior.

## Packages

Build the bridge and CLI from yabridge-flake. The `yabridge` and `yabridgectl` packages and their `-git`, `-experimental` and `-ara` variants now live there exclusively.

```sh
nix build --no-link github:9Prestidigitator/yabridge-flake#yabridge-git github:9Prestidigitator/yabridge-flake#yabridgectl-git
```

## Development

Normal REAPER checks require no yabridge checkout. To test the optional module against the real provider on x86-64 Linux, place the two repositories side by side and run this command from reaper-flake.

```sh
nix build --impure --no-link --file tests/yabridge.nix
```
