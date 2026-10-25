# This file contains the MacOS Homebrew configurations for the system, including taps, brews and casks.
{ pkgs
, ...
}: {

  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      cleanup = "zap";
      upgrade = true;
    };

    taps = [
      "aws/tap"
      "chattymin/tap"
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
      "lazygit"
      "lazydocker"
      "mise"
      "rust"
      "ollama"
      "yq"
      "jq"
      "fd"
      "trufflehog"
      "gitleaks"
      "git-filter-repo"
      "awscli"
      "mole"
      "ffmpeg"
      "rtk"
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
      "chatgpt"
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
    ];
  };
}
