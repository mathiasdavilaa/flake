{ pkgs, ... }:
{
  environment.systemPackages = [ pkgs.quickshell ]; # `qs`: barras e widgets em QML
}
