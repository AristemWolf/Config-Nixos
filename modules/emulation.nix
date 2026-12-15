{ pkgs, ... }:

{
  # Compatibilité AppImage pour Arkeyan Launcher
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  # Émulateurs
  environment.systemPackages = with pkgs; [
    pcsx2
    rpcs3
    ppsspp

    vulkan-tools
    pciutils
  ];
}
