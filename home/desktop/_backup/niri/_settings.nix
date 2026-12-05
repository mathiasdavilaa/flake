{
  input = {
    keyboard = {
      xkb = {
        layout = "us,br";
        options = "caps:escape"; # Caps Lock vira Esc
      };
      repeat-delay = 400; # ms até começar a repetir a tecla
      repeat-rate = 30; # repetições por segundo
    };
    mouse.accel-profile = "flat"; # sem aceleração
    touchpad = {
      tap = { }; # toque para clicar
      natural-scroll = { }; # rolagem invertida (estilo celular)
      dwt = { }; # desliga o touchpad enquanto digita
    };
  };

  gestures.hot-corners.off = { }; # canto da tela não abre a visão geral

  cursor = {
    xcursor-theme = "Bibata-Modern-Ice";
    xcursor-size = 18;
  };

  prefer-no-csd = { }; # pede para os apps não desenharem a própria barra de título

  layout = {
    gaps = 4; # espaço entre janelas (px)
    center-focused-column = "never"; # não centraliza a coluna focada
    default-column-width.proportion = 0.5; # janela nova ocupa metade da tela
    preset-column-widths._children = [
      # larguras do Mod+R
      { proportion = 0.5; }
      { proportion = 0.8; }
      { proportion = 1.0; }
    ];
    focus-ring = {
      # contorno da janela focada
      width = 2;
    };
    border.off = { }; # sem borda extra nas janelas
  };

  screenshot-path = "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png";
}
