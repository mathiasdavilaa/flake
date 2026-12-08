{ pkgs, ... }:
{
  nix = {
    daemonCPUSchedPolicy = "idle"; # builds do nix só usam a cpu que sobra (não atrapalham jogos)
    daemonIOSchedClass = "idle";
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
