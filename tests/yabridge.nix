# Optional integration test. Neither flake needs the other in its input graph.
{
  reaper ? builtins.getFlake (toString ../.),
  yabridge ? builtins.getFlake (toString ../../yabridge-flake),
}: let
  inherit (reaper) homeModules;
  inherit (yabridge) inputs;
  pkgs = import reaper.inputs.nixpkgs {
    system = "x86_64-linux";
    config.allowUnfree = true;
  };
  evaluate = modules:
    inputs.home-manager.lib.homeManagerConfiguration {
      inherit pkgs;
      modules =
        [
          homeModules.reaper
          {
            home = {
              username = "test";
              homeDirectory = "/build/reaper-test";
              stateVersion = "26.05";
            };
            programs.reaper = {
              enable = true;
              preferences.plugIns = {
                vst.enableUserPaths = false;
                clap.enableUserPaths = false;
              };
            };
          }
        ]
        ++ modules;
    };
  standalone = evaluate [];
  provider = yabridge.homeModules.default;
  optionTree = pkgs.lib.mapAttrsRecursiveCond (node: !pkgs.lib.isOption node) (_: _: true);
  platforms = import ./yabridge-platforms.nix {inherit pkgs inputs homeModules provider;};
  integrated = evaluate [provider homeModules.yabridge {programs.reaper.yabridge.enable = true;}];
  direct = evaluate [provider homeModules.yabridge {programs.yabridge.enable = true;}];
  disabled = evaluate [provider homeModules.yabridge];
  paths = evaluation: evaluation.config.programs.reaper.preferences.plugIns;
in
  assert !(standalone.options.programs ? yabridge);
  assert !(standalone.options.programs.reaper ? yabridge);
  assert !(standalone.config.home.activation ? yabridge);
  assert (paths standalone).vst.searchPaths == [] && (paths standalone).clap.searchPaths == [];
  assert (paths disabled).vst.searchPaths == [] && (paths disabled).clap.searchPaths == [];
  assert optionTree integrated.options.programs.yabridge == optionTree integrated.options.programs.reaper.yabridge;
  assert integrated.config.programs.yabridge.enable;
  assert integrated.config.home.activation ? yabridge;
  assert builtins.all (cfg: (paths cfg).vst.searchPaths == ["~/.vst/yabridge" "~/.vst3/yabridge"] && (paths cfg).clap.searchPaths == ["~/.clap/yabridge"]) [integrated direct];
    pkgs.runCommand "reaper-yabridge-integration" {inherit platforms;} "touch $out"
