{config, ...}: {
  programs.reaper.yabridge = {
    enable = true;
    variant = "git";

    # Wine is already installed separately for this user.
    wine.install = false;

    # Use an existing prefix and inherit the five standard plugin directories.
    prefixes.general.path = "${config.home.homeDirectory}/.wine-audio";

    sync = {
      enable = true;
      # Removes verified orphaned centralized wrappers across all registered paths, including manual ones.
      # Set this to false for a first sync or if a plugin drive may be offline.
      prune = true;
      force = false;
    };
  };
}
