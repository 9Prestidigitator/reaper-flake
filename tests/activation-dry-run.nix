{
  lib,
  pkgs,
  runCommand,
  reaimguiWaylandSource,
}: let
  fixture = runCommand "reaper-activation-fixture" {} ''
    mkdir -p "$out/opt/REAPER/InstallData" "$out/share/reaper/Data" "$out/UserPlugins"
    echo seed > "$out/opt/REAPER/InstallData/seed.txt"
    echo theme > "$out/share/reaper/Data/theme.txt"
    echo plugin > "$out/UserPlugins/reaper_reapack.so"
  '';
  evaluated = lib.evalModules {
    specialArgs = {
      inherit pkgs reaimguiWaylandSource;
      lib = lib // {hm.dag.entryAfter = after: data: {inherit after data;};};
    };
    modules = [
      ../modules
      {
        options = {
          assertions = lib.mkOption {
            type = lib.types.listOf lib.types.unspecified;
            default = [];
          };
          warnings = lib.mkOption {
            type = lib.types.listOf lib.types.str;
            default = [];
          };
          home.username = lib.mkOption {
            type = lib.types.str;
            default = "test";
          };
          home.packages = lib.mkOption {
            type = lib.types.listOf lib.types.package;
            default = [];
          };
          home.activation = lib.mkOption {
            type = lib.types.attrsOf lib.types.unspecified;
            default = {};
          };
          xdg.configHome = lib.mkOption {
            type = lib.types.str;
            default = "/unused";
          };
        };
        config.programs.reaper = {
          enable = true;
          installPackage = false;
          package = fixture;
          configPath = "/REAPER_TEST_ROOT";
          activation.allowRunning = true;
          ini.sections.reaper.test = "managed";
          lineFiles.files."Scripts/test.lua" = ["managed line"];
          resourceFiles.files."generated.txt" = pkgs.writeText "generated-resource" "generated";
          resourceLinks.files."linked.txt" = pkgs.writeText "linked-resource" "linked";
          theme.packages = [fixture];
          extensions.sws = {
            enable = true;
            package = runCommand "test-sws" {} ''
              mkdir -p "$out/UserPlugins" "$out/Scripts"
              echo plugin > "$out/UserPlugins/sws.so"
              echo script > "$out/Scripts/sws.lua"
            '';
          };
          extensions.reapack = {
            packagesByRepository = {};
            enable = true;
            package = fixture;
            synchronizeOnActivation = true;
          };
        };
      }
    ];
  };
  withReaImGui = settings:
    (evaluated.extendModules {
      modules = [
        {
          programs.reaper = {
            experimental.reaimgui-wayland.enable = true;
            extensions.reaimgui = settings;
          };
        }
      ];
    }).config.programs.reaper.extensions.reaimgui;
  stable = pkgs.callPackage ../packages/reaimgui.nix {};
  experimental = pkgs.callPackage ../packages/reaimgui.nix {waylandSource = reaimguiWaylandSource;};
  withActions = actions:
    (evaluated.extendModules {
      modules = [{programs.reaper.actions = actions;}];
    }).config;
  shortcuts = {
    main = {
      J = 40285;
      "Shift+M" = {
        command = 40716;
        scope = "global";
      };
      "Ctrl+Mousewheel" = 989;
    };
    midiEditor = {
      J = "custom_action";
      "Ctrl+Mousewheel" = {
        command = 40431;
        actionName = "Zoom";
      };
    };
  };
  raw = {
    modifierFlags = 255;
    keyCode = 200;
    command = 42;
  };
  bindings = withActions {
    inherit shortcuts;
    keyBindings = [raw];
  };
  lines = bindings.programs.reaper.lineFiles.files."reaper-kb.ini";
  collision = withActions {
    inherit shortcuts;
    keyBindings = [(raw // {keyCode = 249;})];
  };
  withPackages = settings:
    (evaluated.extendModules {
      modules = [{programs.reaper.extensions.reapack = settings;}];
    }).config;
  tool = {
    repository = "My Repo";
    category = "Scripts/MIDI";
    name = "Tool.lua";
  };
  pinned =
    tool
    // {
      name = "Pinned.lua";
      pin = true;
      version = "1.0";
    };
  grouped = {packagesByRepository."My Repo"."Scripts/MIDI" = [tool.name];};
  mixed = withPackages (grouped // {packages = [pinned];});
  flat = withPackages {packages = [pinned tool];};
  duplicate = withPackages (grouped // {packages = [tool];});
  activation = pkgs.writeText "reaper-test-activation.json" (builtins.toJSON
    (map (name: evaluated.config.home.activation.${name}.data)
      ["reaper" "reaperThemePackages" "reaperReapack"]));
in
  assert evaluated.config.programs.reaper.extensions.reaimgui.package == stable;
  assert !(withReaImGui {}).enable;
  assert (withReaImGui {enable = true;}).package
  == (
    if pkgs.stdenv.hostPlatform.isLinux
    then experimental
    else stable
  );
  assert (withReaImGui {package = stable;}).package == stable;
  assert lib.all (a: a.assertion) bindings.assertions;
  assert lib.all (prefix: lib.any (lib.hasPrefix prefix) lines) [
    "KEY 1 74 40285 0"
    "KEY 1 74 _custom_action 32060"
    "KEY 5 77 40716 0"
    "KEY 5 77 1 102"
    "KEY 255 2041 40431 32060"
    "KEY 255 200 42 0"
  ];
  assert lib.any (a: !a.assertion && lib.hasInfix "Conflicting REAPER shortcuts" a.message) collision.assertions;
  assert mixed.home.activation.reaperReapack.data == flat.home.activation.reaperReapack.data;
  assert lib.any (a: !a.assertion && lib.hasInfix "unique repository" a.message) duplicate.assertions;
    runCommand "reaper-activation-dry-run-tests" {
      nativeBuildInputs = [pkgs.python3];
      ACTIVATION_ENTRIES = activation;
      TEST_SHELL = pkgs.runtimeShell;
    } ''
      python3 ${./test_activation_dry_run.py} -v
      touch "$out"
    ''
