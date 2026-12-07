{ inputs, pkgs, ... }:
{
  home.packages = with pkgs; [
    zip
    unzip
    unrar
    libnotify # notify-send
    tree
    nix-search-tv # search for packages nixpkgs/NixOS/home-manager
    proton-pass-cli # pass-cli: password manager
    discordo # discord client for terminal
    ani-cli # watch anime on terminal
    tdf # terminal pdf reader
    mangal # terminal manga downloader
    lazyspotify # terminal spofity
    inputs.tuimessenger.packages.${pkgs.stdenv.hostPlatform.system}.default # `tuimessenger tui`
  ];
}
