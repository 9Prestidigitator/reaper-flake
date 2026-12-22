{
  pkgs,
  inputs,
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
          inputs.self.homeModules.reaper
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
              yabridge = {
                inherit enable;
                package = throw "unsupported bridge package evaluated";
                wine.initialize = true;
                settings."*".group = "test";
                # This combination would fail validation on a supported platform.
                variant = "stable";
                pullRequests = [527];
              };
            };
          }
        ];
      }).activationPackage.drvPath;
  in
    assert generation true == generation false; true;
in
  assert builtins.all check ["aarch64-linux" "x86_64-darwin" "aarch64-darwin"];
    pkgs.runCommand "yabridge-platforms" {} "touch $out"
