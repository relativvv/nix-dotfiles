# This file contains the MacOS Homebrew configurations for the system, including taps, brews and casks.
{ pkgs
, ...
}: {

  homebrew = {
    enable = true;
    # Keep app updates writable without relying on sudo environment preservation.
    caskArgs.appdir = "~/Applications";

    onActivation = {
      autoUpdate = true;
      # "uninstall" removes undeclared packages but keeps their app data; "zap" deletes it too.
      cleanup = "uninstall";
      upgrade = true;
    };

    taps = [
      {
        name = "cameroncooke/axe";
        trusted = true;
      }
      {
        name = "chattymin/tap";
        trusted = true;
      }
      {
        name = "shopware/tap";
        trusted = true;
      }
      {
        name = "stablyai/orca";
        trusted = true;
      }
    ];

    brews = [
      "docker-credential-helper"
      "yt-dlp"
      "lazydocker"
      "mise"
      "rust"
      "ollama"
      "yq"
      "trufflehog"
      "gitleaks"
      "git-filter-repo"
      "awscli"
      "mole"
      "ffmpeg"
      "rtk"
      # iOS / Expo development: CocoaPods for native builds, axe to control simulators
      "cocoapods"
      "cameroncooke/axe/axe"
    ];

    casks = [
      "hammerspoon"
      "orbstack"
      "insomnia"
      "minecraft"
      "steam"
      "lm-studio"
      "ghostty"
      "yaak"
      "zen"
      "spotify"
      "cursor"
      "figma"
      {
        # ~/Applications/ChatGPT.app is currently the Codex app.
        name = "chatgpt";
        args.appdir = "/Applications";
      }
      "miro"
      {
        name = "proton-mail";
        greedy = true;
      }
      "whatsapp"
      "slack"
      "discord"
      "visual-studio-code"
      "claude-code@latest"
      "ngrok"
      "zed"
      "codex"
      "shopware-cli"
      "obsidian"
      "obs"
      "openusage"
      "blender"
      "poke-token-bar"
      "stablyai/orca/orca"
      "jetbrains-toolbox"
      # Via cask instead of nixpkgs: the Nix store copy is read-only, so Raycast's self-updater fails.
      "raycast"
    ];
  };
}
