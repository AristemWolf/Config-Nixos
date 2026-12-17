{
  description = "Config NixOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    hyprland.url = "github:hyprwm/Hyprland";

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

    nixcord = {
      url = "github:4evy/nixcord";
    };
  };

  outputs = { nixpkgs, home-manager, ... }@inputs: {
    nixosConfigurations = {
      # Le nom correspond à networking.hostName : `nixos-rebuild switch --flake .`
      # (sans "#...") fonctionne donc directement.
      Aristem = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/aristem
          home-manager.nixosModules.home-manager
        ];
      };
    };
  };
}
