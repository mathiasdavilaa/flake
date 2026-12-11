{ lib, pkgs, ... }:
{
  boot.kernelPackages = pkgs.linuxPackages_zen; # kernel ajustado para desktop e jogos (menos latência)

  services.scx-loader = {
    # escalonador de cpu (sched_ext)
    enable = true;
    config = {
      default_sched = "scx_lavd";
      default_mode = lib.mkDefault "Gaming"; # focado em jogos; o notebook usa Auto (hosts/laptop)
    };
  };
}
