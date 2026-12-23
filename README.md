# nix-dotfiles

## Requirements

You need to install Nix, but we are not using their official installer. Instead, we are using the Determinate Systems Nix Installer. Just simply paste the following command into your terminal and you should be good to go:

```bash
curl -fsSL https://install.determinate.systems/nix | sh -s -- install --determinate --nix-build-group-id 5000 --nix-build-user-id-base 5000
```

> [!TIP]
> Download and install Nix with a setup wizard [here](https://docs.determinate.systems/determinate-nix/) which is most likely to be more reliable

### Homebrew

Some applications need to be installed through homebrew, so we just install it.
* https://brew.sh/

## Setup

1. Clone the repository
```bash
git clone git@github.com:relativvv/nix-dotfiles.git ~/.config/nix-dotfiles
```

2. Initialize the Nix setup with
```bash
nix run nix-darwin -- switch --flake ~/.config/nix-dotfiles
```

3. If you want to apply your changes in the future you need to run
```bash
darwin-rebuild switch --flake ~/.config/nix-dotfiles/ --show-trace
```

### Change default shell

Use the stable path, not a `/nix/store` path, which garbage collection can delete:
```bash
sudo dscl . -create /Users/R.Schulte UserShell /run/current-system/sw/bin/fish
```
