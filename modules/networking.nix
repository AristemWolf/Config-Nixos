{ pkgs, ... }:

{
  networking.hostName = "Aristem";

  # Enable networking
  networking.networkmanager.enable = true;

  # Enable bluetooth
  hardware.bluetooth.enable = true;

  # Démon OpenSSH (ouvre le port 22 sur le réseau local).
  # Si tu n'en as pas besoin : supprime cette ligne.
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };
  # `package` = interface graphique (le défaut n'installe que la version console).
  # Le groupe "wireshark" est déjà dans users.nix.
  programs.wireshark = {
    enable = true;
    package = pkgs.wireshark;
  };

  environment.systemPackages = with pkgs; [
    openssl
  ];
}
