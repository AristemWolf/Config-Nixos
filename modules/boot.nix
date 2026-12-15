{ ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Évite que la partition /boot se remplisse avec les anciennes générations.
  boot.loader.systemd-boot.configurationLimit = 10;
}
