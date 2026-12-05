[
  {
    window-rule = {
      # jogos ligam o vrr no monitor de 144 Hz
      _children = [
        { match._props.app-id = "^steam_app_"; }
        { match._props.app-id = "^gamescope$"; }
        { match._props.app-id = "^org\\.vinegarhq\\.Sober$"; }
        { match._props.app-id = "^Minecraft"; }
      ];
      variable-refresh-rate = true;
    };
  }
  {
    layer-rule = {
      # papel de parede também aparece atrás da visão geral
      match._props.namespace = "wallpaper";
      place-within-backdrop = true;
    };
  }
  {
    window-rule = {
      # WezTerm decide a própria largura (bug de tamanho inicial)
      match._props.app-id = "^org\\.wezfurlong\\.wezterm$";
      default-column-width = { };
    };
  }
  {
    window-rule = {
      # Picture-in-Picture do Firefox abre flutuando
      match._props = {
        app-id = "firefox$";
        title = "^Picture-in-Picture$";
      };
      open-floating = true;
    };
  }
]
