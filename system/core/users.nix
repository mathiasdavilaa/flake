{ pkgs, username, ... }:
{
  users.users.${username} = {
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [
      "wheel" # sudo
      "networkmanager"
    ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAOEOgQNRPabculKvlFEMV/bK2JNvGveJr0Djl1IVA9Y" # laptop
    ];
  };
}
