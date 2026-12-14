{ inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./white.nix

    ./services/networks.nix
    ./services/emu.nix

    ./system/boot.nix
    ./system/locale.nix
    ./system/desktop.nix
    ./system/audio.nix
    ./system/graphics.nix
    ./system/users.nix
    ./system/services.nix
    ./system/packages.nix
    ./system/nix.nix
    ./system/state.nix
  ];

  # Home Manager
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    extraSpecialArgs = { inherit inputs; };

    users."aristem" = import ./hyprland.nix;
  };
}
