{ pkgs, username, ... }:
{
  programs.nh = {
    enable = true;
    flake = "/home/${username}/flake"; # `nh os switch` sem precisar do caminho
    clean = {
      enable = true; # limpeza diária do /nix/store (fora do rebuild)
      dates = "daily";
      extraArgs = "--keep 5";
    };
  };

  # a cada rebuild, apaga as gerações além das 5 últimas (só os links, é instantâneo;
  # o espaço no /nix/store é liberado pelo nh clean diário)
  system.activationScripts.keep5generations = ''
    ${pkgs.nix}/bin/nix-env --profile /nix/var/nix/profiles/system --delete-generations +5 >/dev/null 2>&1 || true
  '';
}
