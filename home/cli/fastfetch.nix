{
  programs.fastfetch = {
    enable = true;
    settings = {
      logo.source = "nixos_small";
      display.separator = "  "; # espaço entre a borda e o valor
      modules = [
        # valores com largura fixa ({x<N} completa com espaços) para a borda direita alinhar
        {
          type = "custom";
          format = "╭────────┬───────────────────────────────╮";
        }
        {
          type = "title";
          key = "│ host   │";
          format = "{host-name<28} │";
        }
        {
          type = "os";
          key = "│ distro │";
          format = "{name} {version-id<22} │"; # NixOS 26.05
        }
        {
          type = "cpu";
          key = "│ cpu    │";
          format = "{name<28} │"; # sem núcleos e frequência
        }
        {
          type = "gpu";
          key = "│ gpu    │";
          format = "{vendor} {name<21} │"; # sem o [Discrete]
        }
        {
          type = "custom";
          format = "├────────┴───────────────────────────────┤";
        }
        {
          type = "custom";
          format = "│ github.com/mathiasdavilaa              │";
        }
        {
          type = "custom";
          format = "╰────────────────────────────────────────╯";
        }
      ];
    };
  };
}
