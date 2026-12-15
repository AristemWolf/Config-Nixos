{ ... }:

{
  services.upower.enable = true;

  virtualisation.docker.enable = true;
  virtualisation.virtualbox.host.enable = true;

  services.udisks2.enable = true;
  services.gvfs.enable = true;

  services.printing.enable = true;
}
