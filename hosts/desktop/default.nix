{
  imports = [
    ./hardware-configuration.nix
    ./ssd.nix
    ./nvidia.nix
    ./usb.nix
  ];

  networking.hostName = "nixos";

  boot.loader.limine.secureBoot = {
    # chaves próprias (sbctl); sem isso a máquina não inicia
    enable = true;
    autoGenerateKeys = true;
    autoEnrollKeys.enable = false;
  };

  system.stateVersion = "26.05"; # não mudar: versão da primeira instalação
}
