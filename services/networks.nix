{ pkgs, ... }:

{

  networking.hostName = "Aristem";
  
  # Enables wireless support via wpa_supplicant
  # networking.wireless.enable = true;

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Enable bluetooth
  hardware.bluetooth.enable = true;

  # Activer le démon OpenSSH
  services.openssh.enable = true;

  programs.wireshark.enable = true;

  # Optionnel : autoriser les clés publiques pour un utilisateur
  # users.users.votre_utilisateur = {
  #   openssh.authorizedKeys.keys = {
  #     "ssh-ed25519 AAAAC3... votre-cle-publique"
  #   ];
  # };

  environment.systemPackages = with pkgs; [
    pkgs.openssl
  ];

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  networking.networkmanager.ensureProfiles.profiles = {
    serv-warno = {
      connection = {
        id = "serv-warno";
        type = "wireguard";
        interface-name = "serv-warno";
        autoconnect = true;
      };
      wireguard = {
        private-key = "MAdUCEdQ6tJscKkyVJdtoaztVZh1bLwCLWvlHjyeX14=";
        private-key-flags = 0;
      };
      "wireguard-peer.3xfu3iW2rw1tcltRa8/UZRY2qve0HhRE5eMV0RS2tF8=" = {
        endpoint = "88.169.188.31:31820";
        preshared-key = "Sy97hzivCQGzkKRkGBlRmtm1d5NEGVdBL9qgy+nU3/w=";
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
