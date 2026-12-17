{ inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules
  ];

  # Home Manager
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    extraSpecialArgs = { inherit inputs; };

    users."aristem" = import ../../home/aristem;
  };
}
