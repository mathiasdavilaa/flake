{ pkgs, ... }:
{
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = true; # deduplica arquivos iguais no /nix/store
      trusted-users = [ "@wheel" ];
    };
  };

  environment.systemPackages = [ pkgs.git ]; # necessário para flakes
}
