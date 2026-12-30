{lib}: let
  inherit (lib) concatMap;

  profileLibDirectories = username: [
    "/etc/profiles/per-user/${username}/lib"
    "~/.nix-profile/lib"
    "/run/current-system/sw/lib"
  ];
in {
  inherit profileLibDirectories;

  profilePaths = username: formats:
    concatMap (
      directory: map (format: "${directory}/${format}") formats
    )
    (profileLibDirectories username);

  knobMode = {
    default = 0;
    circular = 65536;
    relative = 131072;
    linear = 196608;
  };
  parameterAutomationNotifications = {
    ignoreWhenClosed = 0;
    ignoreOutsideUiThread = 2097152;
    ignoreAll = 4194304;
    processAll = 6291456;
  };

  chainPositioning = {
    cascade = 0;
    automatic = 1024;
    modalDefault = 131072;
  };
  floatingPositioning = {
    cascade = 0;
    automatic = 2048;
    modalDefault = 262144;
  };
}
