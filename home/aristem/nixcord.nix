{ inputs, ... }:

{
  imports = [ inputs.nixcord.homeModules.nixcord ];

  programs.nixcord = {
    enable = true;
    # Les réglages (plugins, thème, etc.) vont ici ; voir le README de nixcord.
  };
}
