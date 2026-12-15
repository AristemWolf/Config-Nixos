{ pkgs, ... }:

{
  networking.hostName = "Aristem";

  # Enable networking
  networking.networkmanager.enable = true;

  # Enable bluetooth
  hardware.bluetooth.enable = true;

  # Démon OpenSSH (ouvre le port 22 sur le réseau local).
  # Si tu n'en as pas besoin : supprime cette ligne.
  services.openssh.enable = true;

  # `package` = interface graphique (le défaut n'installe que la version console).
  # Le groupe "wireshark" est déjà dans users.nix.
  programs.wireshark = {
    enable = true;
    package = pkgs.wireshark;
  };

  environment.systemPackages = with pkgs; [
    openssl
  ];

  # ---------------------------------------------------------------------------
  # VPN WireGuard "serv-warno"
  #
  # Les secrets ne sont PLUS dans ce dépôt : ils sont lus depuis un fichier
  # hors dépôt (voir secrets/wireguard.env.example) qui définit :
  #   WG_PRIVATE_KEY, WG_PRESHARED_KEY, WG_ENDPOINT
  # ---------------------------------------------------------------------------
  networking.networkmanager.ensureProfiles.environmentFiles = [
    "/etc/nixos-secrets/wireguard.env"
  ];

  networking.networkmanager.ensureProfiles.profiles = {
    serv-warno = {
      connection = {
        id = "serv-warno";
        type = "wireguard";
        interface-name = "serv-warno";
        autoconnect = true;
      };
      wireguard = {
        private-key = "$WG_PRIVATE_KEY";
        private-key-flags = 0;
      };
      "wireguard-peer.3xfu3iW2rw1tcltRa8/UZRY2qve0HhRE5eMV0RS2tF8=" = {
        endpoint = "$WG_ENDPOINT";
        preshared-key = "$WG_PRESHARED_KEY";
        preshared-key-flags = 0;
        allowed-ips = "10.8.0.0/24;";
        persistent-keepalive = 25;
      };
      ipv4 = {
        address1 = "10.8.0.3/24";
        method = "manual";
        never-default = true;
        ignore-auto-dns = true;
        dns = "10.8.0.1;";
        dns-search = "warnohe.dns.navy;";
      };
      ipv6 = {
        method = "disabled";
      };
    };
  };
}
