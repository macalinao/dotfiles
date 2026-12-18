# Contains all of my Homebrew packages.
{
  config,
  lib,
  pkgs,
  ...
}:

let
  isAarch64 = pkgs.stdenv.hostPlatform.isAarch64;
  games = [
    "openttd"
    "league-of-legends"
    "minecraft"
    # "steam"
  ];
  mode = config.igm.mode;
in
{

  enable = true;

  onActivation = {
    cleanup = "uninstall";
    upgrade = true;
    autoUpdate = true;
    # Homebrew >= 5.1 refuses `brew bundle --cleanup` non-interactively without
    # an explicit force flag; pass one so activation doesn't abort.
    extraFlags = [ "--force-cleanup" ];
  };

  prefix = if isAarch64 then "/opt/homebrew" else "/usr/local";

  taps = [
    "homebrew/bundle"
    # "homebrew/cask"
    "homebrew/cask-versions"
    # "homebrew/core"
    "homebrew/services"
    "acsandmann/tap"
  ];

  brews = [
    "rift"
  ];

  # Mac App Store apps, installed with mas. Needs an App Store sign-in; removing an
  # entry here does not uninstall the app.
  masApps = {
    Amphetamine = 937984704;
  };

  casks = [
    "arc"
    "beeper"
    "brave-browser"
    "chatgpt"
    "claude"
    "codexbar"
    # "dashlane"
    "discord"
    "docker-desktop"
    "figma"
    "granola"
    "keybase"
    "linear"
    "logi-options+"
    "moonlight"
    "private-internet-access"
    "slack"
    "tailscale-app"
    "tor-browser"
    "viber"
  ]
  ++ (lib.optionals (mode == "personal") (
    [
      "autodesk-fusion"
      "bambu-studio"
      "google-drive"
      "ledger-wallet"
      "whatsapp"
    ]
    ++ games
  ));
}
