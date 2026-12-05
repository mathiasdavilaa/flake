{ pkgs, ... }:
{
  home.pointerCursor = {
    # mesmo cursor do niri nos apps gtk e x11
    enable = true;
    name = "Bibata-Modern-Ice";
    package = pkgs.bibata-cursors;
    size = 12;
    gtk.enable = true;
  };
}
