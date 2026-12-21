{
  config,
  lib,
  pkgs,
  reaimguiWaylandSource,
  ...
}: let
  cfg = config.programs.reaper;
  extensions = cfg.extensions;
  system = pkgs.stdenv.hostPlatform.system;
  native = {
    reaimgui = {
      name = "ReaImGui";
      package = pkgs.callPackage ../../packages/reaimgui.nix {
        waylandSource =
          if pkgs.stdenv.hostPlatform.isLinux && cfg.experimental.reaimgui-wayland.enable
          then reaimguiWaylandSource
          else null;
      };
      reapackName = "reaper_imgui.ext";
    };
    jsReaScriptAPI = {
      name = "js_ReaScriptAPI";
      package = pkgs.callPackage ../../packages/js-reascriptapi.nix {};
      reapackName = "js_ReaScriptAPI.ext";
    };
  };

  requested = lib.filterAttrs (key: _: extensions.${key}.enable) native;
  available = lib.filterAttrs (key: _: extensions.${key}.package != null) requested;

  extensionAssertion = _: spec: let
    reapack = extensions.reapack;
    duplicate =
      reapack.enable
      && reapack.packages != null
      && lib.any (pkg:
        pkg.repository == "ReaTeam Extensions" && pkg.category == "API" && pkg.name == spec.reapackName)
      reapack.packages;
  in {
    assertion = !duplicate;
    message = "Remove ${spec.reapackName} from ReaPack packages or packagesByRepository before enabling native ${spec.name}.";
  };
in {
  options.programs.reaper.extensions =
    lib.mapAttrs (_: spec: {
      enable = lib.mkEnableOption "the native ${spec.name} extension";
      package = lib.mkOption {
        type = lib.types.nullOr lib.types.package;
        default =
          if lib.meta.availableOn pkgs.stdenv.hostPlatform spec.package
          then spec.package
          else null;
        defaultText = "The bundled ${spec.name} package when available, otherwise null.";
        description = ''
          Native ${spec.name} package. Its resourcePaths attribute lists files
          relative to the package root and REAPER resource directory.
        '';
      };
    })
    native;

  config = lib.mkIf cfg.enable {
    warnings =
      lib.mapAttrsToList (key: spec: "Skipping ${spec.name} on ${system} because no package is available. To use a custom build, set programs.reaper.extensions.${key}.package.")
      (builtins.removeAttrs requested (builtins.attrNames available));
    assertions = lib.mapAttrsToList extensionAssertion available;
  };
}
