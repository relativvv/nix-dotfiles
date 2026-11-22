{ pkgs, ... }:
let
  # Temporary pin: remove this override once nixpkgs carries Bun 1.4.5 or newer.
  bun_1_4 = pkgs.bun.overrideAttrs (finalAttrs: prevAttrs: {
    version = "1.4.5";
    # src comes from passthru.sources, which we override below.
    __intentionallyOverridingVersion = true;
    passthru = prevAttrs.passthru // {
      sources = prevAttrs.passthru.sources // {
        "aarch64-darwin" = pkgs.fetchurl {
          url = "https://github.com/oven-sh/bun/releases/download/bun-v${finalAttrs.version}/bun-darwin-aarch64.zip";
          hash = "sha256-tda8LhPK8U5XyJZh6J79Bz/xYWW0G/5DiCYWQQYJzRA=";
        };
      };
    };
  });
in
{

  home.packages = with pkgs; [
    devenv
    cachix

    nixfmt

    _1password-cli
    jq
    gnused
    ripgrep
    unixtools.watch
    htop
    coreutils
    pigz
    wget
    mysql84
    cargo
    nmap
    nh

    terraform

    docker-client
    docker-buildx
    dive
    gh
    bun_1_4
  ];
}
