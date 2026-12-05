{ username, ... }:
{
  programs.nh = {
    enable = true;
    flake = "/home/${username}/flake"; # `nh os switch` sem precisar do caminho
    clean = {
      enable = true; # limpeza automática semanal
      extraArgs = "--keep 5"; # mantém só as 5 últimas gerações
    };
  };
}
