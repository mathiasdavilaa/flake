{ config, ... }:
{
  programs.fuzzel = {
    enable = true; # provisório: launcher do Mod+D no niri
    settings.main.include = "${config.xdg.configHome}/fuzzel/tracing.ini"; # cores do tema (home/desktop/theme.nix)
  };
}
