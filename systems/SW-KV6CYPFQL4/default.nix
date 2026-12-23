{
  pkgs,
  home-manager,
  flake,
  lib,
  config,
  ...
}:
{
  imports = [
    ../shared/omniwm.nix
    ../shared/brew.nix
    ../shared/system.nix
    ../shared/fonts.nix
  ];

  system.stateVersion = 5;
  system.primaryUser = "R.Schulte";

  ids.gids.nixbuild = 30000;

  # Login shell must be a stable path, not a /nix/store path: Determinate's
  # automatic GC deletes the old fish after an update and the login breaks.
  # nix-darwin ignores `shell` unless the user is in users.knownUsers, so the
  # actual login shell is set once by hand:
  #   sudo dscl . -create /Users/R.Schulte UserShell /run/current-system/sw/bin/fish
  users.users."R.Schulte" = {
    home = "/Users/R.Schulte";
    shell = "/run/current-system/sw/bin/fish";
  };

  home-manager.users."R.Schulte" = {
    imports = [
      ../../home/SW-KV6CYPFQL4.nix
    ];
  };

  nixpkgs.config.allowUnfree = true;

  programs.fish.enable = true;
  environment.shells = [
    "/run/current-system/sw/bin/fish"
    "${pkgs.fish}/bin/fish"
  ];

  documentation.enable = false;
  documentation.man.enable = true;

  time.timeZone = "Europe/Berlin";

  nix.enable = false;

  # Replaces auto-optimise-store, which races on macOS during substitution.
  # nix.optimise.automatic needs nix.enable, so this mirrors it for Determinate.
  launchd.daemons.nix-optimise = {
    command = "/nix/var/nix/profiles/default/bin/nix store optimise";
    serviceConfig = {
      RunAtLoad = false;
      StartCalendarInterval = [
        {
          Weekday = 7;
          Hour = 4;
          Minute = 15;
        }
      ];
      LowPriorityIO = true;
      ProcessType = "Background";
      StandardErrorPath = "/var/log/nix-optimise.log";
      StandardOutPath = "/var/log/nix-optimise.log";
    };
  };
}
