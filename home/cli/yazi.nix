{ config, lib, ... }:
let
  icons = import ./_yazi-icons.nix; # do shin
  names = builtins.attrNames icons;
  entry = name: key: {
    inherit name;
    text = icons.${key};
  };

  isDir = n: lib.hasSuffix "/" n && n != "*/";
  isExt = lib.hasPrefix "*.";
  isFile = n: !(isDir n) && !(isExt n) && n != "*";
in
{
  programs.yazi = {
    enable = true; # `Y` abre o yazi e, ao sair, fica na pasta onde parou

    settings = {
      mgr = {
        ratio = [
          1
          4
          3
        ]; # largura das colunas: pai, atual, preview
        sort_by = "alphabetical";
        sort_sensitive = true;
        sort_reverse = false;
        sort_dir_first = true; # pastas primeiro
        linemode = "none";
        show_hidden = false;
        show_symlink = true;
      };
      preview = {
        tab_size = 2;
        max_width = 600;
        max_height = 900;
        cache_dir = "${config.xdg.cacheHome}/yazi";
      };
    };

    theme.icon = {
      # converte para o formato atual; prepend mantém os ícones padrão para o resto
      prepend_exts = map (n: entry (lib.removePrefix "*." n) n) (builtins.filter isExt names);
      prepend_dirs = map (n: entry (lib.removeSuffix "/" n) n) (builtins.filter isDir names);
      prepend_files = map (n: entry n n) (builtins.filter isFile names);
      append_conds = [
        # ícones genéricos de pasta e arquivo
        {
          "if" = "dir";
          text = icons."*/";
        }
        {
          "if" = "!dir";
          text = icons."*";
        }
      ];
    };
  };
}
