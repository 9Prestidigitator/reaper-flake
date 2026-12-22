{
  pkgs,
  inputs,
}: let
  inherit (inputs.self) homeModules;
  home = "/build/yabridge-test";
  evaluate = modules:
    (inputs.home-manager.lib.homeManagerConfiguration {
      inherit pkgs;
      modules =
        [
          {
            home = {
              username = "test";
              homeDirectory = home;
              stateVersion = "26.05";
            };
          }
        ]
        ++ modules;
    }).config;
  standalone = evaluate [homeModules.yabridge {programs.yabridge.enable = true;}];
  integrated = evaluate [
    homeModules.reaper
    homeModules.yabridge
    {
      programs.reaper = {
        enable = true;
        preferences.plugIns = {
          vst.enableUserPaths = false;
          clap.enableUserPaths = false;
        };
        yabridge = {
          enable = true;
          wine.install = false;
          prefixes = {
            first.path = "${home}/wine";
            second = {
              path = "${home}/other";
              pluginPaths = ["Audio" "${home}/manual"];
            };
          };
          settings = {
            "*" = {group = "fallback";};
            "Z*" = {group = "first";};
            "A*" = {group = "second";};
          };
          settingsOrder = ["Z*"];
          sync.force = true;
        };
      };
    }
  ];
  plugins = integrated.programs.reaper.preferences.plugIns;
  settings = integrated.home.file.".clap/yabridge/yabridge.toml".source;
  changed = evaluate [
    homeModules.yabridge
    {
      programs.yabridge = {
        enable = true;
        pluginPaths = [];
        sync.prune = true;
      };
    }
  ];
  disabled = evaluate [homeModules.yabridge {}];
in
  assert !(disabled.home.activation ? yabridge);
  assert standalone.programs.yabridge.package == inputs.self.packages.x86_64-linux.yabridge-git;
  assert integrated.programs.yabridge.enable;
  assert builtins.elem standalone.programs.yabridge.wine.package standalone.home.packages;
  assert !(builtins.elem integrated.programs.yabridge.wine.package integrated.home.packages);
  assert builtins.elem integrated.programs.yabridge.package integrated.home.packages;
  assert integrated.programs.yabridge.package == standalone.programs.yabridge.package;
  assert plugins.vst.searchPaths == ["~/.vst/yabridge" "~/.vst3/yabridge"];
  assert plugins.clap.searchPaths == ["~/.clap/yabridge"];
    pkgs.runCommand "yabridge-integration" {nativeBuildInputs = [pkgs.python3];} ''
      export HOME=${home} XDG_CONFIG_HOME=${home}/.config
      export VST_PATH=/nix/store/unwritable LXVST_PATH=/nix/store/unwritable CLAP_PATH=/nix/store/unwritable VST3_PATH=/nix/store/unwritable
      vst="$HOME/wine/drive_c/Program Files/VstPlugins"
      mkdir -p "$vst" "$HOME/other/Audio" "$HOME/manual"
      cd "$HOME"
      cat > plugin.c <<'C'
      __declspec(dllexport) void *VSTPluginMain(void *host) { return 0; }
      __declspec(dllexport) void *GetPluginFactory(void) { return 0; }
      __declspec(dllexport) int clap_entry = 0;
      C
      ${pkgs.llvmPackages.clang-unwrapped}/bin/clang --target=x86_64-windows-msvc -c plugin.c -o plugin.obj
      ${pkgs.llvmPackages.lld}/bin/lld-link /dll /noentry /out:plugin.dll plugin.obj
      cp plugin.dll "$vst/Test.dll"
      cp plugin.dll other/Audio/Second.vst3
      cp plugin.dll other/Audio/Third.clap
      ctl=${integrated.programs.yabridge.ctlPackage}/bin/yabridgectl
      "$ctl" add "$HOME/manual"
      run() { "$@"; }
      ${integrated.home.activation.yabridge.data}
      ${integrated.home.activation.yabridge.data}
      "$ctl" list
      test "$("$ctl" list | wc -l)" = 3
      test -f .vst/yabridge/Test.so
      test -f .clap/yabridge/Third.clap
      test -f .vst3/yabridge/Second.vst3/Contents/x86_64-linux/Second.so
      python3 -c 'import tomllib; assert list(tomllib.load(open("${settings}", "rb"))) == ["Z*", "A*", "*"]'
      ${changed.home.activation.yabridge.data}
      test "$("$ctl" list)" = "$HOME/manual"
      test ! -e .vst/yabridge/Test.so
      test -f "$vst/Test.dll"
      touch "$out"
    ''
