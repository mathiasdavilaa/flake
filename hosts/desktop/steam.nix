# Steam só no desktop (no notebook não uso): biblioteca no SSD de jogos (ssd.nix)
{ pkgs, username, ... }:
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

  # a steam processa os shaders vulkan (fossilize) com poucos núcleos por padrão: usa os 12 threads da cpu do desktop
  home-manager.users.${username}.home.file.".local/share/Steam/steam_dev.cfg".text = ''
    unShaderBackgroundProcessingThreads 12
  '';
}
