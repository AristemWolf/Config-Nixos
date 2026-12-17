{ pkgs, inputs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default
    ./hyprland.nix
    ./nixcord.nix

  ];

  home.username = "aristem";
  home.homeDirectory = "/home/aristem";
  home.stateVersion = "26.05"; # ne pas changer

  home.packages = [
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
  };

  # Les réglages (plugins, thème, etc.) vont ici ; voir le README de nixcord.
  programs.nixcord = {
    enable = true;
  };

  programs.quickshell = {
    enable = true;
    # Désactivé pendant le développement :
    systemd.enable = false;
  };

  programs.keepassxc = {
    enable = true;

    # settings = {
    #   Browser = {
    #     Enabled = true;
    #   };
    # };
  };
}
