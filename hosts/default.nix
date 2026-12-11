# Cada host = pasta em hosts/ + módulos compartilhados (system/ e home/).
# O nome à esquerda tem que ser igual ao networking.hostName do host,
# assim `nh os switch` e `nixos-rebuild switch --flake ~/flake` acham sozinhos.
{ self, inputs, ... }:
let
  inherit (inputs.nixpkgs) lib;
  username = "mad";

  hosts = {
    pole = ./desktop;
    nixos = ./laptop;
  };

  mkHost =
    dir:
    lib.nixosSystem {
      specialArgs = { inherit self inputs username; };
      modules = [
        dir
        "${self}/system"
        "${self}/home"
      ];
    };

  installed = lib.filterAttrs (
    _: dir: builtins.pathExists (dir + "/hardware-configuration.nix")
  ) hosts; # host sem hardware-configuration.nix ainda não existe
in
builtins.mapAttrs (_: mkHost) installed
