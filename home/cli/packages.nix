{ inputs, pkgs, ... }:
let
  # o do nixpkgs (2026-08-18) falha no login por QR ("websocket: RSV1 set..."), corrigido depois no upstream
  discordo = pkgs.discordo.overrideAttrs {
    version = "0-unstable-2026-11-17";
    src = pkgs.fetchFromGitHub {
      owner = "ayn2op";
      repo = "discordo";
      rev = "976d7584f1a9db706c4304eba0d2b1782ffc4450";
      hash = "sha256-RlK4+Fq5hfM1YqTRDjd+daHBbuyD3GvuXYeuJehIRSs=";
    };
    vendorHash = "sha256-7M1jZvuhT58TwcXe78TOuwWh6yRIfmcGgP+2P8ssv2A=";
  };
in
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
