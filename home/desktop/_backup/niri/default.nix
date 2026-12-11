{
  config,
  osConfig,
  lib,
  pkgs,
  ...
}:
{
  wayland.windowManager.niri = {
    enable = true;
    settings = import ./_settings.nix // {
      _children = import ./_outputs.nix ++ import ./_rules.nix; # monitores e regras de janela
      binds = import ./_binds.nix {
        inherit lib pkgs;
        pulsar = lib.getExe osConfig.programs.pulsar.package; # cli da shell (system/desktop/pulsar.nix)
      };
      cursor = {
        # mesmo cursor de home/desktop/cursor.nix
        xcursor-theme = config.home.pointerCursor.name;
        xcursor-size = config.home.pointerCursor.size;
      };
    };
    extraConfig = lib.mkMerge [
      (lib.mkBefore ''include optional=true "colors.kdl"'') # cores do wallpaper (matugen da pulsar) primeiro, o resto da config pode sobrescrever
      (builtins.readFile ./_animations.kdl) # animações em kdl (têm shaders)
    ];
  };
}
