{ inputs, config, ... }:
{
  imports = [ inputs.sysc-greet.nixosModules.default ];

  services.sysc-greet = {
    enable = true;
    compositor = "niri";
    niriPackage = config.programs.niri.package; # sem isso, procura o niri no PATH
  };
}
