{ pkgs, ... }:
{
  programs.steam = {
    enable = true; # no sistema: precisa de libs 32-bit e regras de controle
    extraCompatPackages = [ pkgs.proton-ge-bin ]; # proton-ge: mais jogos funcionando e correções extras
    extraPackages = [ pkgs.mangohud ]; # `mangohud %command%`: fps e uso de cpu/gpu na tela
  };

  programs.gamescope = {
    enable = true; # `gamescope -f -- %command%`: roda o jogo isolado, com menos atraso
    capSysNice = true;
  };
}
