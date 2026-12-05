{
  config,
  lib,
  pkgs,
  ...
}:
{
  wayland.windowManager.niri = {
    enable = true;
    settings = import ./_settings.nix // {
      _children = import ./_outputs.nix ++ import ./_rules.nix; # monitores e regras de janela
      binds = import ./_binds.nix { inherit lib pkgs; };
      cursor = {
        # mesmo cursor de home/desktop/cursor.nix
        xcursor-theme = config.home.pointerCursor.name;
        xcursor-size = config.home.pointerCursor.size;
      };
    };
    extraConfig = builtins.readFile ./_animations.kdl + ''
      include optional=true "tracing.kdl"
    ''; # animações em kdl (têm shaders) + cores do tema (home/desktop/theme.nix)
  };
}
