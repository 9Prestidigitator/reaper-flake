{
  config,
  lib,
  reaBool,
  reaperLib,
  ...
}: let
  inherit (lib) mkOption types;
  inherit (reaperLib) reaperPreference reaperCodecs;
  cfg = config.programs.reaper.preferences.plugIns.reaimgui;
in {
  options.programs.reaper.preferences.plugIns.reaimgui = {
    restoreWindowSettings = reaBool "Restore window position, size, dock state and table settings.";
    enableDocking = reaBool "Enable docking by default.";
    dockWithShift = reaBool "Dock only while holding Shift.";
    enableWindowSplitting = reaBool "Enable window splitting when docking.";
    transparentDocking = reaBool "Make windows transparent when docking.";
    enableKeyboardNavigation = reaBool "Enable keyboard navigation by default.";
    alwaysCaptureKeyboardShortcuts = reaBool "Always capture keyboard shortcuts from the global scope.";
    alwaysShowNavigationCursor = reaBool "Always show the navigation cursor.";
    moveMouseWhenNavigating = reaBool "Teleport the mouse cursor when navigating.";
    graphicsRenderer = mkOption {
      type = types.nullOr types.singleLineStr;
      default = null;
      description = "GDK graphics renderer identifier (opengl3 on Linux).";
    };
    disableHardwareBlitting = reaBool "Disable hardware blitting on the GDK backend.";
  };

  config.programs.reaper.ini.contributions = reaperPreference.contributions [
    {
      path = "preferences.plugIns.reaimgui.restoreWindowSettings";
      gui = "Restore window position, size, dock state and table settings";
      value = cfg.restoreWindowSettings;
      section = "reaimgui";
      key = "nosavedsettings";
      codec = reaperCodecs.bool {
        trueValue = 0;
        falseValue = 1;
      };
    }
    {
      path = "preferences.plugIns.reaimgui.enableDocking";
      gui = "Enable docking by default";
      value = cfg.enableDocking;
      section = "reaimgui";
      key = "dockingenable";
      codec = "bool";
    }
    {
      path = "preferences.plugIns.reaimgui.dockWithShift";
      gui = "Dock only while holding Shift";
      value = cfg.dockWithShift;
      section = "reaimgui";
      key = "dockingwithshift";
      codec = "bool";
    }
    {
      path = "preferences.plugIns.reaimgui.enableWindowSplitting";
      gui = "Enable window splitting when docking";
      value = cfg.enableWindowSplitting;
      section = "reaimgui";
      key = "dockingnosplit";
      codec = reaperCodecs.bool {
        trueValue = 0;
        falseValue = 1;
      };
    }
    {
      path = "preferences.plugIns.reaimgui.transparentDocking";
      gui = "Make windows transparent when docking";
      value = cfg.transparentDocking;
      section = "reaimgui";
      key = "dockingtransparentpayload";
      codec = "bool";
    }
    {
      path = "preferences.plugIns.reaimgui.enableKeyboardNavigation";
      gui = "Enable keyboard navigation by default";
      value = cfg.enableKeyboardNavigation;
      section = "reaimgui";
      key = "navenable";
      codec = "bool";
    }
    {
      path = "preferences.plugIns.reaimgui.alwaysCaptureKeyboardShortcuts";
      gui = "Always capture keyboard shortcuts from the global scope";
      value = cfg.alwaysCaptureKeyboardShortcuts;
      section = "reaimgui";
      key = "navcapturekbd";
      codec = "bool";
    }
    {
      path = "preferences.plugIns.reaimgui.alwaysShowNavigationCursor";
      gui = "Always show the navigation cursor";
      value = cfg.alwaysShowNavigationCursor;
      section = "reaimgui";
      key = "navcuralways";
      codec = "bool";
    }
    {
      path = "preferences.plugIns.reaimgui.moveMouseWhenNavigating";
      gui = "Teleport the mouse cursor when navigating";
      value = cfg.moveMouseWhenNavigating;
      section = "reaimgui";
      key = "navmovemouse";
      codec = "bool";
    }
    {
      path = "preferences.plugIns.reaimgui.graphicsRenderer";
      gui = "GDK graphics renderer identifier (opengl3 on Linux)";
      value = cfg.graphicsRenderer;
      section = "reaimgui";
      key = "renderer_gdk";
      codec = "identity";
    }
    {
      path = "preferences.plugIns.reaimgui.disableHardwareBlitting";
      gui = "Disable hardware blitting on the GDK backend";
      value = cfg.disableHardwareBlitting;
      section = "reaimgui";
      key = "forcecpu_gdk";
      codec = "bool";
    }
  ];
}
