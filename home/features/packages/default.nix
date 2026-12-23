{ pkgs, ... }:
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
    nmap
    nh

    terraform

    docker-client
    docker-buildx
    dive
    gh
    bun
  ];
}
