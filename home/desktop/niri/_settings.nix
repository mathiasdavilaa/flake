# Configs do niri do hakuspace (github.com/hakuimaku/hakuspace), exceto monitores,
# mouse e layout do teclado, que são os meus
{
  input = {
    keyboard = {
      xkb = {
        layout = "us,br";
        options = "caps:escape"; # Caps Lock vira Esc
      };
      numlock = { }; # liga o NumLock ao iniciar
    };
    mouse.accel-profile = "flat"; # sem aceleração
    touchpad = {
      tap = { }; # toque para clicar
      natural-scroll = { }; # rolagem invertida (estilo celular)
    };
  };

  prefer-no-csd = { }; # pede para os apps não desenharem a própria barra de título
  screenshot-path = "~/Pictures/Screenshots/screenshot_%Y-%m-%d_%H-%M-%S.png";

  overview = {
    zoom = 0.6; # tamanho dos workspaces na visão geral
    backdrop-color = "#262626";
    workspace-shadow = {
      softness = 60;
      spread = 12;
      offset._props = {
        x = 0;
        y = 10;
      };
      color = "#000000ee";
    };
  };

  layout = {
    gaps = 5; # espaço entre as janelas e até a borda da tela (px)
    center-focused-column = "on-overflow"; # centraliza a coluna focada só se ela não couber
    always-center-single-column = { }; # janela sozinha fica no centro
    preset-column-widths._children = [
      # larguras do switch-preset-column-width
      { proportion = 0.5; }
      { proportion = 0.65; }
      { proportion = 0.8; }
      { proportion = 1.0; }
    ];
    default-column-width.proportion = 0.5; # janela nova ocupa metade da tela

    focus-ring = {
      width = 1; # contorno na janela focada (cor padrão do niri)
      inactive-color = "#505050";
      urgent-color = "#9b0000";
    };
    border.off = { };

    shadow = {
      on = { }; # sombra nas janelas
      draw-behind-window = true;
      softness = 20;
      spread = 5;
      offset._props = {
        x = 0;
        y = 0;
      };
      color = "rgba(0, 0, 0, 0.7)";
    };

    tab-indicator = {
      # indicador das abas em colunas no modo abas
      on = { };
      hide-when-single-tab = { };
      place-within-column = { };
      gap = 10;
      width = 4;
      length._props.total-proportion = 1.0;
      position = "right";
      gaps-between-tabs = 4;
      corner-radius = 16;
      active-color = "red";
      inactive-color = "gray";
      urgent-color = "blue";
    };
  };

  gestures = {
    dnd-edge-view-scroll = {
      # arrastar algo até a borda rola as colunas
      trigger-width = 30;
      delay-ms = 100;
      max-speed = 1500;
    };
    dnd-edge-workspace-switch = {
      # arrastar algo até o topo/base troca de workspace
      trigger-height = 50;
      delay-ms = 100;
      max-speed = 1500;
    };
    hot-corners.off = { }; # nenhum canto da tela abre a visão geral
  };

  environment = {
    ELECTRON_OZONE_PLATFORM_HINT = "auto"; # apps electron (vesktop, zapzap...) em wayland
    QT_QPA_PLATFORM = "wayland";
    QT_QPA_PLATFORMTHEME = "gtk3";
    QT_QPA_PLATFORMTHEME_QT6 = "gtk3";
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
    QT_AUTO_SCREEN_SCALE_FACTOR = "1";
    GDK_BACKEND = "wayland,x11";
    MOZ_ENABLE_WAYLAND = "1";
    MOZ_DBUS_REMOTE = "1";
    _JAVA_AWT_WM_NONREPARENTING = "1"; # minecraft e apps java
    SDL_VIDEODRIVER = "wayland,x11";
    CLUTTER_BACKEND = "wayland";
  };
}
