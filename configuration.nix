# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, inputs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./white.nix
      ./services/networks.nix
      ./services/emu.nix
    ];


    home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.backupFileExtension = "backup";
      home-manager.extraSpecialArgs = { inherit inputs; };
      home-manager.users."aristem" = import ./hyprland.nix;

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Temp
  services.upower.enable = true;
  virtualisation.docker = {
    enable = true;
  };

  # Set your time zone.
  time.timeZone = "Europe/Paris";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "fr_FR.UTF-8";
    LC_IDENTIFICATION = "fr_FR.UTF-8";
    LC_MEASUREMENT = "fr_FR.UTF-8";
    LC_MONETARY = "fr_FR.UTF-8";
    LC_NAME = "fr_FR.UTF-8";
    LC_NUMERIC = "fr_FR.UTF-8";
    LC_PAPER = "fr_FR.UTF-8";
    LC_TELEPHONE = "fr_FR.UTF-8";
    LC_TIME = "fr_FR.UTF-8";
  };

  # Enable the X11 windowing system.
  # services.xserver.enable = true;

  # Enable the GNOME Desktop Environment.
  # services.xserver.desktopManager.gnome.enable = true;

  services.xserver.enable = true;
  services.displayManager.gdm.enable = false;

  # services.displayManager.sddm.enable = true;


  services.displayManager.defaultSession = "hyprland";
  services.displayManager.autoLogin.enable = false;

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
    package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };

  # Configure console keymap
  console.keyMap = "fr";

  # Pour le gestionnaire de fichier
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."aristem" = {
    isNormalUser = true;
    description = "aristem";
    extraGroups = [ "networkmanager" "wheel" "docker" "vboxusers" "wireshark" ];
    packages = with pkgs; [
    #  thunderbird
    ];
  };

  # Install firefox.
  programs.firefox.enable = true;

  virtualisation.virtualbox.host.enable = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.xserver.videoDrivers = [
    "nvidia"
  ];

  hardware.nvidia.open = true;

  hardware.nvidia.modesetting.enable = true;

  hardware.nvidia.prime = {
    intelBusId = "PCI:0@0:2:0";
    nvidiaBusId = "PCI:1@0:0:0";

    offload.enable = true;
    offload.enableOffloadCmd = true;
  };

  programs.steam.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Flake
  nix.settings.experimental-features = [ "nix-command" "flakes" ];


  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
  #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.

  pkgs.git
  pkgs.zip
  pkgs.rar
  pkgs.unzip

  pkgs.starship

  pkgs.hexedit

  pkgs.playerctl
  pkgs.ffmpeg
  pkgs.kitty

  pkgs.yazi

  # texte editor
  pkgs.zed-editor
  pkgs.jq #json
  pkgs.libreoffice

  # Gestionnaire de fichier
  pkgs.thunar
  pkgs.udiskie

  (pkgs.python3.withPackages (ps: with ps; [
    numpy
    matplotlib
    gmpy2
    cryptography
    levenshtein
    scapy
    pwntools
    ropper
  ]))

  # Gestionnaire de mot de passe
  pkgs.keepassxc

  pkgs.vlc

  # Jeux
  pkgs.discord
  pkgs.steam
  pkgs.prismlauncher

  pkgs.wireshark

  pkgs.plantuml

  pkgs.ocaml
  pkgs.ocamlformat
  pkgs.ocamlPackages.utop
  pkgs.ocamlPackages.findlib
  pkgs.ocamlPackages.ocamlc-loc
  pkgs.ocamlPackages.ocaml-lsp
  pkgs.ocamlPackages.graphics
  pkgs.libX11

  # Java 17
  (openjdk17.override {
    enableJavaFX = true;
  })

  # Créateur de shell
  pkgs.quickshell

  # Pour utiliser la commande make
  pkgs.gnumake

  pkgs.cmatrix
  pkgs.fastfetch

  pkgs.asciiquarium
  pkgs.cava

  pkgs.blueman

  pkgs.btop
  pkgs.usbutils

  pkgs.wl-clipboard

  pkgs.docker
  pkgs.gcc
  pkgs.tree
  pkgs.file

  pkgs.picocom
  pkgs.go
  pkgs.mqtt-explorer

  pkgs.wget

  # Unknown
  pkgs.inetutils # fournit telnet, ftp, ping, traceroute, etc.
  pkgs.dig       # fournit uniquement l'outil client dig (plus léger que pkgs.bind)

  pkgs.musescore

  pkgs.gdb
  pkgs.exiftool
  pkgs.ropgadget
  pkgs.checksec
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

}
