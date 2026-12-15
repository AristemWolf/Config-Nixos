{ pkgs, inputs, ... }:

{
  # Compatibilité X11 et gestionnaire de connexion.
  # NB : aucun gestionnaire de connexion n'est activé (GDM désactivé), donc
  # `defaultSession` ne sert à rien tant que Hyprland est lancé à la main
  # depuis un TTY. Pour un écran de connexion : SDDM ou greetd.
  services.xserver.enable = true;
  services.displayManager.gdm.enable = false;
  services.displayManager.defaultSession = "hyprland";
  services.displayManager.autoLogin.enable = false;

  # Hyprland (version du flake). Config utilisateur : home/aristem/.
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;

    package =
      inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;

    portalPackage =
      inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
  };

  # Clavier
  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };
  console.keyMap = "fr";

  # Applications installées via leur module (et non via packages.nix)
  programs.firefox.enable = true;
  programs.steam.enable = true;
}
