# Portable Intel + NVIDIA (PRIME offload : l'iGPU affiche, le GPU NVIDIA est
# utilisé à la demande, par ex. avec `nvidia-offload <commande>`).
{ pkgs, ... }:

{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia.open = true;
  hardware.nvidia.modesetting.enable = true;

  hardware.nvidia.prime = {
    intelBusId = "PCI:0@0:2:0";
    nvidiaBusId = "PCI:1@0:0:0";

    offload.enable = true;
    offload.enableOffloadCmd = true;
  };

  environment.systemPackages = with pkgs; [
    vulkan-tools
    pciutils
  ];
}
