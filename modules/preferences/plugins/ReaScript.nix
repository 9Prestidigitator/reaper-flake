{
  config,
  lib,
  options,
  pkgs,
  reaBool,
  reaperLib,
  ...
}: let
  inherit (lib) literalExpression mkEnableOption mkOption types;
  inherit (reaperLib) reaperBitfield reaperPreference;

  cfg = config.programs.reaper.preferences.plugIns.reascript;
in {
  options.programs.reaper.preferences.plugIns.reascript = {
    clearConsoleOnEmptyMessage = reaBool "Clear the ReaScript console on an empty ShowConsoleMsg call.";
    clearConsoleBeforeRunning = reaBool "Clear the console before running any ReaScript.";
    outputErrorsWhenIdeOpen = reaBool "Output errors to the console when the IDE is open.";
    doNotAutoOpenConsole = reaBool "Do not automatically open the ReaScript console.";
    doubleClickJumpsToDefinition = reaBool "Jump to the function definition on double-click.";
    luaTimeoutSeconds = mkOption {
      type = types.nullOr (types.addCheck types.number (n: n >= 0));
      default = null;
      description = "Timeout limit for Lua ReaScripts in seconds.";
    };
    ideWatchIntervalMs = mkOption {
      type = types.nullOr types.ints.unsigned;
      default = null;
      description = "IDE watch window update interval in milliseconds (the dialog displays seconds).";
    };
    maximumAutocompleteSuggestions = mkOption {
      type = types.nullOr types.ints.unsigned;
      default = null;
      description = "Maximum visible autocomplete suggestions.";
    };
    ideColors = mkOption {
      type = types.nullOr types.singleLineStr;
      default = null;
      description = "Space-separated IDE color values from the ide_colors entry in reaper.ini.";
    };

    python = {
      enable = mkEnableOption "Python support in REAPER";

      libraryDirectory = mkOption {
        type = types.nullOr types.singleLineStr;
        default = null;
        description = "Custom Python library directory. When Python is enabled, this defaults to the package's lib directory.";
      };
      libraryName = mkOption {
        type = types.nullOr types.singleLineStr;
        default = null;
        description = "Python shared library filename. When Python is enabled, this defaults to the library from the selected package.";
      };
      package = mkOption {
        type = types.package;
        default = pkgs.python3;
        defaultText = literalExpression "pkgs.python3";
        description = ''
          Python package made available to REAPER for Python ReaScripts when
          using the module's default `programs.reaper.package`.
        '';
      };
    };
  };

  config.programs.reaper.ini = {
    contributions =
      reaperPreference.contributions [
        {
          path = "preferences.plugIns.reascript.python.libraryDirectory";
          gui = "Custom path to Python dll directory";
          value =
            if cfg.python.libraryDirectory != null || !cfg.python.enable
            then cfg.python.libraryDirectory
            else "${cfg.python.package}/lib";
          section = "reaper";
          key = "pythonlibpath64";
        }
        {
          path = "preferences.plugIns.reascript.python.libraryName";
          gui = "Force ReaScript to use specific Python library";
          value =
            if cfg.python.libraryName != null || !cfg.python.enable
            then cfg.python.libraryName
            else if pkgs.stdenv.hostPlatform.isDarwin
            then "libpython${cfg.python.package.pythonVersion}.dylib"
            else "libpython${cfg.python.package.pythonVersion}.so";
          section = "reaper";
          key = "pythonlibdll64";
        }
        {
          path = "preferences.plugIns.reascript.luaTimeoutSeconds";
          gui = "Timeout limit for Lua ReaScripts in seconds";
          value = cfg.luaTimeoutSeconds;
          section = "reaper";
          key = "reascripttimeout";
          codec = "float";
        }
        {
          path = "preferences.plugIns.reascript.ideWatchIntervalMs";
          gui = "IDE watch window update interval in milliseconds (the dialog displays seconds)";
          value = cfg.ideWatchIntervalMs;
          section = "reaper";
          key = "reascriptwatchms";
          codec = "integer";
        }
        {
          path = "preferences.plugIns.reascript.maximumAutocompleteSuggestions";
          gui = "Maximum visible autocomplete suggestions";
          value = cfg.maximumAutocompleteSuggestions;
          section = "reaper";
          key = "edit_sug";
          codec = "integer";
        }
        {
          path = "preferences.plugIns.reascript.ideColors";
          gui = "Space-separated IDE color values from the ide_colors entry in reaper.ini";
          value = cfg.ideColors;
          section = "reaper";
          key = "ide_colors";
          codec = "identity";
        }
      ]
      ++ map (entry: entry // {section = "reaper";}) (reaperBitfield.contributions {
        edit_flags = [
          {
            optionPath = "preferences.plugIns.reascript.doubleClickJumpsToDefinition";
            gui = "Jump to the function definition on double-click";
            option = cfg.doubleClickJumpsToDefinition;
            bit = 1;
          }
        ];
        reascript = [
          {
            optionPath = "preferences.plugIns.reascript.clearConsoleOnEmptyMessage";
            gui = "Clear the ReaScript console on an empty ShowConsoleMsg call";
            option = cfg.clearConsoleOnEmptyMessage;
            bit = 2;
            inverted = true;
          }
          {
            optionPath = "preferences.plugIns.reascript.clearConsoleBeforeRunning";
            gui = "Clear the console before running any ReaScript";
            option = cfg.clearConsoleBeforeRunning;
            bit = 4;
          }
          {
            optionPath = "preferences.plugIns.reascript.outputErrorsWhenIdeOpen";
            gui = "Output errors to the console when the IDE is open";
            option = cfg.outputErrorsWhenIdeOpen;
            bit = 8;
          }
          {
            optionPath = "preferences.plugIns.reascript.doNotAutoOpenConsole";
            gui = "Do not automatically open the ReaScript console";
            option = cfg.doNotAutoOpenConsole;
            bit = 16;
          }
          {
            optionPath = "preferences.plugIns.reascript.python.enable";
            gui = "Enable Python for use with ReaScript";
            # Explicit false disables Python. The option default leaves the bit alone.
            configured = options.programs.reaper.preferences.plugIns.reascript.python.enable.highestPrio < (lib.mkOptionDefault false).priority;
            option = cfg.python.enable;
            bit = 1;
          }
        ];
      });
  };
}
