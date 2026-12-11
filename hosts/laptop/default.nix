# Para ativar: gere o hardware-configuration.nix no laptop com
#   nixos-generate-config --show-hardware-config > ~/flake/hosts/laptop/hardware-configuration.nix
# e rode `sudo nixos-rebuild switch --flake ~/flake#nixos` (o nome é o hostName, não o da pasta).
{ username, ... }:
{
  imports = [ ./hardware-configuration.nix ];

  networking.hostName = "nixos"; # igual ao nome em hosts/default.nix

  services.scx-loader.config.default_mode = "Auto"; # escalonador equilibrado: gasta menos bateria que o Gaming

  users.users.${username}.initialPassword = "nixos"; # só vale ao criar o usuário; troque com `passwd`

  system.stateVersion = "26.05"; # versão da instalação do laptop (ver /etc/nixos/configuration.nix)
}
