{ pkgs, ... }:
{
  boot.loader = {
    systemd-boot.enable = false;
    efi.canTouchEfiVariables = true;
    limine = {
      enable = true;
      efiSupport = true;
      maxGenerations = 5; # a /boot tem só 200 MB (dividida com o windows): só as 5 últimas gerações
    };
  };

  environment.systemPackages = with pkgs; [
    sbctl # chaves do secure boot
    efibootmgr # ver e editar as entradas de boot da uefi
  ];
}
