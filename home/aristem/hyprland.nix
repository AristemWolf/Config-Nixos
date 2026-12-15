{ ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;

    # Hyprland est déjà installé au niveau système (modules/desktop.nix, depuis
    # le flake hyprland). On évite ici d'en installer une 2e version (nixpkgs).
    package = null;
    portalPackage = null;

    configType = "lua";

    systemd = {
      enable = true;
      variables = [ "--all" ];
    };

    # Fichier principal ; il charge ensuite les modules (require "modules.xxx").
    extraConfig = builtins.readFile ./hypr/hyprland.lua;
  };

  # Modules Lua -> ~/.config/hypr/modules/
  xdg.configFile."hypr/modules".source = ./hypr/modules;
}
