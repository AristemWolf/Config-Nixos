{ ... }:

{
  users.users."aristem" = {
    isNormalUser = true;
    description = "aristem";

    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
      "vboxusers"
      "wireshark"
      "dialout" # accès aux ports série (whitecat / picocom)
    ];
  };
}
