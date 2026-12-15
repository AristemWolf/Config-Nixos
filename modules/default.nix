# Point d'entrée des modules système : pour ajouter un sujet, crée un fichier
# dans ce dossier et ajoute-le ci-dessous.
{ ... }:

{
  imports = [
    # Système
    ./boot.nix
    ./locale.nix
    ./nix.nix
    ./state.nix
    ./users.nix

    # Matériel et bureau
    ./graphics.nix
    ./audio.nix
    ./desktop.nix

    # Réseau et services
    ./networking.nix
    ./services.nix

    # Logiciels
    ./packages.nix
    ./dev.nix
    ./emulation.nix
    ./whitecat.nix
  ];
}
