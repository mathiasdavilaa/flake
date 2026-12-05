# Para ativar: gere o hardware-configuration.nix no laptop com
#   nixos-generate-config --show-hardware-config > ~/flake/hosts/laptop/hardware-configuration.nix
# e rode `sudo nixos-rebuild switch --flake ~/flake#laptop`.
{
  imports = [ ./hardware-configuration.nix ];

  networking.hostName = "nixos"; # igual ao nome em hosts/default.nix

  system.stateVersion = "26.05"; # versão da instalação do laptop (ver /etc/nixos/configuration.nix)
}
