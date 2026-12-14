{ pkgs, inputs, ... }:

{
  # X11 compatibility and display-manager settings.
  # GDM remains disabled as in the original configuration.
  services.xserver.enable = true;
  services.displayManager.gdm.enable = false;
  services.displayManager.defaultSession = "hyprland";
  services.displayManager.autoLogin.enable = false;

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;

    package =
      inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;

    portalPackage =
      inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
  };

  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };

  console.keyMap = "fr";

  programs.firefox.enable = true;
  programs.steam.enable = true;
}
