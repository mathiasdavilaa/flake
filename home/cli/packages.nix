{ inputs, pkgs, ... }:
{
  home.packages = with pkgs; [
    zip
    unzip
    unrar # não-livre (precisa do allowUnfree)
    libnotify # notify-send
    tree
    nix-search-tv # busca pacotes e opções do nixpkgs/NixOS/home-manager
    proton-pass-cli # pass-cli: senhas do Proton Pass no terminal
    discordo # Discord no terminal
    ani-cli # assistir anime pelo terminal
    inputs.tuimessenger.packages.${pkgs.stdenv.hostPlatform.system}.default # `tuimessenger tui`
  ];
}
