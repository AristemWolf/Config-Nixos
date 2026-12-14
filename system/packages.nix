{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    zip
    rar
    unzip

    starship
    hexedit

    playerctl
    ffmpeg
    kitty
    yazi

    # Text editor and document tools
    zed-editor
    jq
    libreoffice

    # File manager
    thunar
    udiskie

    # Python environment
    (python3.withPackages (ps: with ps; [
      numpy
      matplotlib
      gmpy2
      cryptography
      levenshtein
      scapy
      pwntools
      ropper
    ]))

    # Password manager
    keepassxc

    vlc

    # Games and communication
    discord
    steam
    prismlauncher

    wireshark
    plantuml

    # OCaml
    ocaml
    ocamlformat
    ocamlPackages.utop
    ocamlPackages.findlib
    ocamlPackages.ocamlc-loc
    ocamlPackages.ocaml-lsp
    ocamlPackages.graphics
    libX11

    # Java 17 with JavaFX
    (openjdk17.override {
      enableJavaFX = true;
    })

    # Shell and terminal tools
    quickshell
    gnumake
    cmatrix
    fastfetch
    asciiquarium
    cava
    btop

    # Bluetooth and hardware tools
    blueman
    usbutils

    # Clipboard
    wl-clipboard

    # Development and system tools
    docker
    gcc
    tree
    file
    picocom
    go
    mqtt-explorer
    wget

    # Network tools
    inetutils
    dig

    # Other tools
    musescore
    gdb
    exiftool
    ropgadget
    checksec
  ];

}
