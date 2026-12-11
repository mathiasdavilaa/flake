# Regras de janela do hakuspace + a regra de VRR dos jogos
[
  {
    layer-rule = {
      # wallpaper do quickshell também aparece no fundo da visão geral
      match._props.namespace = "^shell-wallpaper$";
      place-within-backdrop = true;
    };
  }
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
    window-rule = {
      # cantos arredondados em todas as janelas
      geometry-corner-radius = 16;
      clip-to-geometry = true;
    };
  }
  {
    window-rule = {
      # janela com foco "levanta" da tela: sombra grande e suave
      match._props.is-active = true;
      shadow = {
        on = { };
        softness = 45;
        spread = 8;
        offset._props = {
          x = 0;
          y = 10;
        };
        color = "#000000cc";
      };
    };
  }
  {
    window-rule = {
      # janelas sem foco ficam planas (sem sombra)
      match._props.is-active = false;
      shadow.off = { };
    };
  }
  {
    window-rule = {
      match._props.app-id = "^com\\.mitchellh\\.ghostty$";
      opacity = 0.9; # só o terminal fica transparente (com ou sem foco); o resto é sólido
      draw-border-with-background = false; # o anel de foco não pinta por trás (mudava a transparência ao focar)
      shadow.draw-behind-window = false; # a sombra da janela ativa também não
    };
  }
  {
    window-rule = {
      # desfoque atrás das janelas transparentes
      match._props.app-id = ".*";
      background-effect = {
        xray = true;
        blur = true;
        noise = 0.05;
        saturation = 2;
      };
    };
  }
  {
    window-rule = {
      # picture-in-picture abre flutuando
      _children = [
        {
          match._props = {
            app-id = "zen$";
            title = "^Picture-in-Picture$";
          };
        }
        {
          match._props = {
            app-id = "app.zen_browser.zen$";
            title = "^Picture-in-Picture$";
          };
        }
        {
          match._props = {
            app-id = "firefox$";
            title = "^Picture-in-Picture$";
          };
        }
      ];
      open-floating = true;
    };
  }
  {
    window-rule = {
      match._props.app-id = "Pinentry-gtk";
      open-floating = true;
      min-width = 400;
      min-height = 200;
    };
  }
  {
    window-rule = {
      # navegador abre maximizado
      _children = [
        { match._props.app-id = "zen"; }
        { match._props.app-id = "app.zen_browser.zen"; }
        { match._props.app-id = "firefox"; }
      ];
      open-maximized = true;
    };
  }
  {
    window-rule = {
      # diálogos do sistema (abrir/salvar arquivo) flutuando
      match._props.app-id = "^(xdg-desktop-portal-(gtk|gnome)|org\\.freedesktop\\.impl\\.portal\\.desktop\\.(gtk|gnome))$";
      open-floating = true;
      min-width = 400;
      min-height = 600;
    };
  }
  {
    window-rule = {
      # janelas do quickshell flutuando
      match._props.app-id = "qs";
      open-floating = true;
      min-width = 600;
      min-height = 800;
    };
  }
]
