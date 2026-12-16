{
  lib,
  runCommand,
}: let
  reaperActions = import ../modules/lib/actions.nix {inherit lib;};
  symbols = ["!" "\"" "#" "$" "%" "&" "'" "(" ")" "*" "+" "," "-" "." "/" ":" ";" "<" "=" ">" "?" "@" "[" "\\" "]" "^" "_" "`" "{" "|" "}" "~"];
  expectedKeyCodes = [33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 58 59 60 61 62 63 64 91 92 93 94 95 96 123 124 125 126];
  bindingFor = shortcut:
    reaperActions.shortcut {
      inherit shortcut;
      command = 1007;
    };
  selectEncoding = binding: {
    inherit (binding) keyCode modifierFlags;
  };
  actual = map (shortcut: selectEncoding (bindingFor shortcut)) symbols;
  expected =
    map (keyCode: {
      inherit keyCode;
      modifierFlags = 0;
    })
    expectedKeyCodes;
  dollar = bindingFor "$";
  physicalDollar = bindingFor "Shift+4";
  controlDollar = bindingFor "Ctrl+$";
  literalPlus = bindingFor "+";
  physicalPlus = bindingFor "Shift+plus";
  # Actions dialog captures from REAPER 7.86, Linux x86_64.
  wheels = {
    Mousewheel = 2040;
    "Ctrl+Mousewheel" = 2041;
    "Alt+Mousewheel" = 2042;
    "Shift+Mousewheel" = 2044;
    "Ctrl+Shift+Mousewheel" = 2045;
    "Ctrl+Alt+Shift+Mousewheel" = 2047;
    "Super+Mousewheel" = 2032;
    HorizWheel = 2008;
    "Ctrl+HorizWheel" = 2009;
    "Ctrl+Control+Mousewheel" = 2041;
  };
  midiWheel = reaperActions.shortcut {
    shortcut = "Ctrl+Shift+Mousewheel";
    section = "midiEditor";
    command = 2020;
    comment = "";
  };
in
  assert actual == expected;
  assert dollar.keyCode == 36;
  assert dollar.modifierFlags == 0;
  assert physicalDollar.keyCode == 52;
  assert physicalDollar.modifierFlags == 5;
  assert controlDollar.keyCode == 36;
  assert controlDollar.modifierFlags == 8;
  assert literalPlus.keyCode == 43;
  assert literalPlus.modifierFlags == 0;
  assert physicalPlus.keyCode == 187;
  assert physicalPlus.modifierFlags == 5;
  assert lib.all lib.id (lib.mapAttrsToList (shortcut: code:
    selectEncoding (bindingFor shortcut)
    == {
      modifierFlags = 255;
      keyCode = code;
    })
  wheels);
  assert lib.hasPrefix "KEY 255 2045 2020 32060" (reaperActions.formatKeyBinding midiWheel);
    runCommand "reaper-actions-shortcut-tests" {} ''
      touch "$out"
    ''
