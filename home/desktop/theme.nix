# Tema Tracing (input github:mathiasdavilaa/tracing-theme, atualize com `nix flake update tracing`):
# coloca os arquivos de cores na pasta de cada app; o app só precisa de uma linha de include.
# Para um app novo: crie o port no repositório do tema e adicione a linha aqui + o include no app.
{ inputs, lib, ... }:
let
  ports = "${inputs.tracing}/ports";

  files = {
    "kitty/tracing.conf" = "kitty/Tracing.conf"; # kitty.nix: include tracing.conf
    "niri/tracing.kdl" = "niri/tracing.kdl"; # niri: include "tracing.kdl"
    "fuzzel/tracing.ini" = "fuzzel/tracing.ini"; # fuzzel.nix: include=
    "fish/themes/Tracing.theme" = "fish/Tracing.theme"; # fish.nix: fish_config theme choose
    "gtk-3.0/tracing.css" = "gtk/tracing.css"; # gtk.nix: @import
    "gtk-4.0/tracing.css" = "gtk/tracing.css";
    "vesktop/themes/tracing.theme.css" = "vesktop/tracing.theme.css"; # discord.nix: enabledThemes
    "zed/themes/tracing.json" = "zed/themes/tracing.json"; # zed.nix: theme = "Tracing"
  };

  missing = lib.filter (port: !builtins.pathExists "${ports}/${port}") (lib.attrValues files);
in
{
  assertions = [
    {
      assertion = missing == [ ];
      message = "tema tracing: ports que não existem na versão do input (rode `nix flake update tracing`?): ${toString missing}";
    }
  ];

  xdg.configFile = lib.mapAttrs (_: port: { source = "${ports}/${port}"; }) files;
}
