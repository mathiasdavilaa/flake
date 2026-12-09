{ pkgs, ... }:
{
  fonts.fontconfig.enable = true; # faz os apps acharem as fontes do home-manager

  home.packages = with pkgs; [
    geist-font # Geist e Geist Mono (zed)
    nerd-fonts.geist-mono # GeistMono Nerd Font (ghostty)
    nerd-fonts.symbols-only # ícones para as fontes sem Nerd Font
    dm-mono # tema system24 do vesktop
  ];
}
