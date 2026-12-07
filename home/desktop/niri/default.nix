{
  config,
  lib,
  pkgs,
  ...
}:
let
  shell = "${config.home.homeDirectory}/Projects/shell/shell"; # shell pulsar (fora do flake)
in
{
  wayland.windowManager.niri = {
    enable = true;
    settings = import ./_settings.nix // {
      _children =
        import ./_outputs.nix
        ++ import ./_rules.nix
        ++ [
          {
            spawn-at-startup = [
              "qs"
              "-p"
              shell
            ];
          }
        ]; # monitores, regras de janela e autostart da pulsar
      binds = import ./_binds.nix {
        inherit lib pkgs;
        pulsar = "${shell}/bin/pulsar";
      };
      cursor = {
        # mesmo cursor de home/desktop/cursor.nix
        xcursor-theme = config.home.pointerCursor.name;
        xcursor-size = config.home.pointerCursor.size;
      };
    };
    extraConfig = lib.mkMerge [
      (lib.mkBefore ''include optional=true "tracing.kdl"'') # cores do tema primeiro, o resto da config pode sobrescrever
      (builtins.readFile ./_animations.kdl) # animações em kdl (têm shaders)
    ];
  };
}
