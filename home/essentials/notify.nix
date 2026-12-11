{ pkgs, ... }:
{
  home.packages = [ pkgs.libnotify ]; # notify-send
}
