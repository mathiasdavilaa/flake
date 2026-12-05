{ lib, pkgs, ... }:
{
  wayland.windowManager.niri = {
    enable = true;
    settings = import ./_settings.nix // {
      _children = import ./_outputs.nix ++ import ./_rules.nix; # monitores, window-rule e layer-rule
      binds = import ./_binds.nix { inherit lib pkgs; };
    };
  };
}
