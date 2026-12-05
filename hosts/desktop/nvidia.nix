{
  hardware.graphics = {
    enable = true;
    enable32Bit = true; # jogos 32-bit (steam/proton)
  };

  services.xserver.videoDrivers = [ "nvidia" ]; # carrega o driver mesmo sem X11
  boot.kernelParams = [ "nvidia.NVreg_UsePageAttributeTable=1" ]; # melhora o desempenho da gpu na cpu amd

  hardware.nvidia = {
    modesetting.enable = true; # necessário para wayland (niri)
    open = true; # módulo de kernel aberto (RTX 2060 é suportada)
  };
}
