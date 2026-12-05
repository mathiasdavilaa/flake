[
  {
    output = {
      _args = [ "HDMI-A-1" ]; # AOC 22B1WG5, à esquerda
      mode = "1920x1080@60.000";
      position._props = {
        x = 0;
        y = 0;
      };
    };
  }
  {
    output = {
      _args = [ "DP-3" ]; # LG UltraGear, à direita
      variable-refresh-rate._props.on-demand = true; # vrr só nas janelas com a regra de jogos (_rules.nix)
      mode = "1920x1080@143.981";
      position._props = {
        x = 1920;
        y = 0;
      };
    };
  }
]
