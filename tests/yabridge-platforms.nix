{
  pkgs,
  inputs,
  homeModules,
  provider,
}: let
  check = system: let
    target = import inputs.nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };
    generation = enable:
      (inputs.home-manager.lib.homeManagerConfiguration {
        pkgs = target;
        modules = [
          homeModules.reaper
          homeModules.yabridge
          provider
          {
            home = {
              username = "test";
              homeDirectory =
                if target.stdenv.isDarwin
                then "/Users/test"
                else "/home/test";
              stateVersion = "26.05";
            };
            programs.reaper = {
              enable = true;
              preferences.plugIns = {
                vst.enableUserPaths = false;
                clap.enableUserPaths = false;
              };
              yabridge.enable = enable;
            };
          }
        ];
      }).activationPackage.drvPath;
  in
    assert generation true == generation false; true;
in
  assert builtins.all check ["aarch64-linux" "x86_64-darwin" "aarch64-darwin"];
    pkgs.runCommand "yabridge-platforms" {} "touch $out"
