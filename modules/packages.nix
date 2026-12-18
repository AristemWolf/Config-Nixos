# Applications et outils du quotidien.
# (Outils de développement : voir dev.nix.)
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Base
    git
    file
    tree
    wget
    jq

    # Archives
    zip
    unzip
    rar

    # Terminal
    kitty
    yazi
    starship
    fastfetch
    btop
    cava
    cmatrix
    asciiquarium

    # Fichiers et disques
    thunar
    udiskie

    # Bureautique
    libreoffice
    zed-editor
    musescore

    # Audio / vidéo
    vlc
    ffmpeg
    playerctl
    obs-studio
    obs-cmd
    brightnessctl

    # Communication et jeux (Steam : voir programs.steam dans desktop.nix)
    prismlauncher

    # Matériel
    blueman
    usbutils

    # Presse-papier (Wayland)
    wl-clipboard

    # Réseau
    inetutils
    dig
  ];
}
