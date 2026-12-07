{
  programs.kitty = {
    enable = true;

    font.name = "GeistMono Nerd Font";
    extraConfig = "include colors.conf"; # cores do wallpaper (matugen da pulsar); recarrega sozinho

    shellIntegration.mode = "no-cursor"; # integração com o fish, sem mudar o cursor

    keybindings = {
      "ctrl+shift+enter" = "new_window_with_cwd"; # nova janela/aba na pasta atual
      "ctrl+shift+t" = "new_tab_with_cwd";
    };

    settings = {
      confirm_os_window_close = 0; # fecha sem perguntar
      cursor_shape = "block";
      cursor_trail = 3; # rastro ao mover o cursor (ms parado antes de aparecer)
      cursor_trail_decay = "0.1 0.4"; # tempo para o rastro sumir (mín. e máx., em segundos)
      cursor_trail_start_threshold = 2; # só aparece em saltos de 2+ células
      window_padding_width = 8;
      scrollback_lines = 100000;
      copy_on_select = "no";
    };
  };
}
