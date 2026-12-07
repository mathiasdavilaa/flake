{ pkgs, ... }:
{
  home.packages = [
    pkgs.kdePackages.dolphin
    pkgs.kdePackages.dolphin-plugins
  ]; # file manager
}
