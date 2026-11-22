{
  description = "Home Manager configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    determinate.url = "https://flakehub.com/f/DeterminateSystems/determinate/3.24.3";

    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { self
    , determinate
    , nix-darwin
    , home-manager
    , ...
    }:
    let
      extraArgs = {
        flake = self;
      };
    in
    {
      darwinConfigurations = {
        "SW-KV6CYPFQL4" = nix-darwin.lib.darwinSystem {
          specialArgs = extraArgs // {
            remapKeys = false;
          };
          system = "aarch64-darwin";
          modules = [
            ./systems/SW-KV6CYPFQL4
            home-manager.darwinModules.default
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.extraSpecialArgs = extraArgs;
            }
            determinate.darwinModules.default
            {
              determinateNix.customSettings = {
                # auto-optimise-store races on macOS ("create_hard_link: File exists")
                # and nix-darwin flags it as store-corrupting on darwin. A weekly
                # launchd job (launchd.daemons.nix-optimise) handles it instead.
                lazy-trees = true;
                trusted-users = [ "root" "R.Schulte" ];
                trusted-substituters = [
                  "https://cachix.cachix.org"
                  "https://nixpkgs.cachix.org"
                ];
                trusted-public-keys = [
                  "cachix.cachix.org-1:eWNHQldwUO7G2VkjpnjDbWwy4KQ/HNxht7H4SSoMckM="
                  "nixpkgs.cachix.org-1:q91R6hxbwFvDqTSDKwDAV4T5PxqXGxswD8vhONFMeOE="
                  "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
                ];
              };
            }
          ];
        };
      };
    };
}
