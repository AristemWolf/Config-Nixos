{ pkgs, inputs, ... }:

{
  home.username = "aristem";
  home.homeDirectory = "/home/aristem";
  home.stateVersion = "26.05";

  imports = [
    inputs.noctalia.homeModules.default
  ];

  home.packages = [
    inputs.noctalia.packages.${pkgs.system}.default
  ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
  };

  programs.quickshell = {
    enable = true;
    # Désactivé pendant le développement :
    systemd.enable = false;
  };

  programs.keepassxc = {
    enable = true;

    settings = {
      Browser = {
        Enabled = true;
      };
    };
  };

  wayland.windowManager.hyprland = {
    enable = true;

    configType = "lua";

    systemd = {
      enable = true;
      variables = [ "--all" ];
    };

    extraConfig = builtins.readFile ./hyprland.lua;
  };
}
