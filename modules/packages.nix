{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Desktop
    kitty
    brave
    chromium
    loupe
    mpv
    libreoffice

    # Development
    neovim
    git
    python3

    # Utilities
    pstree
    wget
    curl
    unzip
    fzf
    htop
    fastfetch
    pciutils
    usbutils
    libva-utils

    # Media
    wl-clipboard
    xdg-utils
    yt-dlp
    ffmpeg
    ani-cli

    # Fun
    cowsay
    cmatrix
  ];
}
