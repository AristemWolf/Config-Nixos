{
  description = "Config NixOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    hyprland.url = "github:hyprwm/Hyprland";
    hyprland-plugins = {
      url = "github:hyprwm/hyprland-plugins";
      inputs.hyprland.follows = "hyprland";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    whitecat-console = {
      url = "github:whitecatboard/whitecat-console";
      flake = false;
    };

  };

  outputs = { self, nixpkgs, nixpkgs-unstable, noctalia, home-manager, hyprland, ... }@inputs:
  {
    nixosConfigurations = {
      # PC Fixe (Desktop)
      desktop = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./configuration.nix
          home-manager.nixosModules.home-manager
        ];
      };
      # Alias de compatibilitÃ©
      nixos = self.nixosConfigurations.desktop;
      Aristem = self.nixosConfigurations.desktop;


    };
  };
}
