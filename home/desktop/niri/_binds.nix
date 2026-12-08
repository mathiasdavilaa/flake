{
  lib,
  pkgs,
  pulsar,
}:
let
  workspaceBinds = lib.mergeAttrsList (
    map (n: {
      "Mod+${toString n}".focus-workspace = n; # vai para o workspace N
      "Mod+Ctrl+${toString n}".move-column-to-workspace = n; # move a coluna para o workspace N
    }) (lib.range 1 9)
  );

  clipboard = import ./_clipboard.nix { inherit pkgs; };

  call =
    args:
    [
      pulsar
      "call"
    ]
    ++ args; # ipc da shell

  whenLocked = action: { _props.allow-when-locked = true; } // action; # funciona com a tela bloqueada
in
workspaceBinds
// {
  "Mod+Shift+Slash".show-hotkey-overlay = { }; # lista de atalhos

  "Mod+Return" = {
    _props.hotkey-overlay-title = "Open a Terminal: kitty";
    spawn = "kitty";
  };
  "Mod+D" = {
    _props.hotkey-overlay-title = "Run an Application: Pulsar launcher";
    spawn = call [ "launcher" ];
  };
  "Mod+Shift+W" = {
    _props.hotkey-overlay-title = "Pick a Wallpaper: Pulsar";
    spawn = call [ "wallpaper" ];
  };
  "Mod+Comma" = {
    _props.hotkey-overlay-title = "Open Settings: Pulsar";
    spawn = call [ "settings" ];
  };
  "Mod+Escape" = {
    _props.hotkey-overlay-title = "Open the Dashboard: Pulsar";
    spawn = call [ "dashboard" ];
  };
  "Super+Alt+S" = {
    # leitor de tela (liga/desliga)
    _props = {
      allow-when-locked = true;
      hotkey-overlay-title = null;
    };
    spawn-sh = "pkill orca || exec orca";
  };

  "XF86AudioRaiseVolume" = whenLocked {
    spawn = call [
      "volume"
      "up"
    ];
  };
  "XF86AudioLowerVolume" = whenLocked {
    spawn = call [
      "volume"
      "down"
    ];
  };
  "XF86AudioMute" = whenLocked {
    spawn = call [
      "volume"
      "mute"
    ];
  };
  "XF86AudioMicMute" = whenLocked {
    spawn = call [
      "mic"
      "mute"
    ];
  };
  "XF86AudioPlay" = whenLocked {
    spawn = call [
      "play"
      "toggle"
    ];
  };
  "XF86AudioStop" = whenLocked {
    spawn = call [
      "play"
      "toggle"
    ];
  }; # a pulsar não tem stop: pausa
  "XF86AudioPrev" = whenLocked {
    spawn = call [
      "play"
      "prev"
    ];
  };
  "XF86AudioNext" = whenLocked {
    spawn = call [
      "play"
      "next"
    ];
  };
  "XF86MonBrightnessUp" = whenLocked {
    spawn = call [
      "brightness"
      "up"
    ];
  }; # monitor focado, por DDC/CI
  "XF86MonBrightnessDown" = whenLocked {
    spawn = call [
      "brightness"
      "down"
    ];
  };

  "Mod+Grave" = {
    _props.repeat = false; # não repete segurando a tecla
    toggle-overview = { }; # visão geral dos workspaces
  };
  "Mod+Q" = {
    _props.repeat = false;
    close-window = { };
  };

  "Mod+Left".focus-column-left = { };
  "Mod+Down".focus-window-down = { };
  "Mod+Up".focus-window-up = { };
  "Mod+Right".focus-column-right = { };
  "Mod+H".focus-column-left = { };
  "Mod+J".focus-window-down = { };
  "Mod+K".focus-window-up = { };
  "Mod+L".focus-column-right = { };

  "Mod+Ctrl+Left".move-column-left = { };
  "Mod+Ctrl+Down".move-window-down = { };
  "Mod+Ctrl+Up".move-window-up = { };
  "Mod+Ctrl+Right".move-column-right = { };
  "Mod+Ctrl+H".move-column-left = { };
  "Mod+Ctrl+J".move-window-down = { };
  "Mod+Ctrl+K".move-window-up = { };
  "Mod+Ctrl+L".move-column-right = { };

  "Mod+Home".focus-column-first = { };
  "Mod+End".focus-column-last = { };
  "Mod+Ctrl+Home".move-column-to-first = { };
  "Mod+Ctrl+End".move-column-to-last = { };

  "Mod+Shift+Left".focus-monitor-left = { };
  "Mod+Shift+Down".focus-monitor-down = { };
  "Mod+Shift+Up".focus-monitor-up = { };
  "Mod+Shift+Right".focus-monitor-right = { };
  "Mod+Shift+H".focus-monitor-left = { };
  "Mod+Shift+J".focus-monitor-down = { };
  "Mod+Shift+K".focus-monitor-up = { };
  "Mod+Shift+L".focus-monitor-right = { };

  "Mod+Shift+Ctrl+Left".move-column-to-monitor-left = { };
  "Mod+Shift+Ctrl+Down".move-column-to-monitor-down = { };
  "Mod+Shift+Ctrl+Up".move-column-to-monitor-up = { };
  "Mod+Shift+Ctrl+Right".move-column-to-monitor-right = { };
  "Mod+Shift+Ctrl+H".move-column-to-monitor-left = { };
  "Mod+Shift+Ctrl+J".move-column-to-monitor-down = { };
  "Mod+Shift+Ctrl+K".move-column-to-monitor-up = { };
  "Mod+Shift+Ctrl+L".move-column-to-monitor-right = { };

  "Mod+Page_Down".focus-workspace-down = { };
  "Mod+Page_Up".focus-workspace-up = { };
  "Mod+U".focus-workspace-down = { };
  "Mod+I".focus-workspace-up = { };
  "Mod+Ctrl+Page_Down".move-column-to-workspace-down = { };
  "Mod+Ctrl+Page_Up".move-column-to-workspace-up = { };
  "Mod+Ctrl+U".move-column-to-workspace-down = { };
  "Mod+Ctrl+I".move-column-to-workspace-up = { };
  "Mod+Shift+Page_Down".move-workspace-down = { };
  "Mod+Shift+Page_Up".move-workspace-up = { };
  "Mod+Shift+U".move-workspace-down = { };
  "Mod+Shift+I".move-workspace-up = { };

  "Mod+WheelScrollDown" = {
    _props.cooldown-ms = 150; # evita trocar vários workspaces de uma vez
    focus-workspace-down = { };
  };
  "Mod+WheelScrollUp" = {
    _props.cooldown-ms = 150;
    focus-workspace-up = { };
  };
  "Mod+Ctrl+WheelScrollDown" = {
    _props.cooldown-ms = 150;
    move-column-to-workspace-down = { };
  };
  "Mod+Ctrl+WheelScrollUp" = {
    _props.cooldown-ms = 150;
    move-column-to-workspace-up = { };
  };
  "Mod+WheelScrollRight".focus-column-right = { };
  "Mod+WheelScrollLeft".focus-column-left = { };
  "Mod+Ctrl+WheelScrollRight".move-column-right = { };
  "Mod+Ctrl+WheelScrollLeft".move-column-left = { };
  "Mod+Shift+WheelScrollDown".focus-column-right = { };
  "Mod+Shift+WheelScrollUp".focus-column-left = { };
  "Mod+Ctrl+Shift+WheelScrollDown".move-column-right = { };
  "Mod+Ctrl+Shift+WheelScrollUp".move-column-left = { };

  "Mod+BracketLeft".consume-or-expel-window-left = { }; # junta/separa a janela da coluna à esquerda
  "Mod+BracketRight".consume-or-expel-window-right = { };
  "Mod+Shift+Comma".consume-window-into-column = { }; # puxa a janela da direita para esta coluna
  "Mod+Shift+Period".expel-window-from-column = { }; # tira a janela da coluna

  "Mod+R".switch-preset-column-width = { }; # alterna entre as larguras pré-definidas
  "Mod+Shift+R".switch-preset-column-width-back = { };
  "Mod+Ctrl+Shift+R".switch-preset-window-height = { };
  "Mod+Ctrl+R".reset-window-height = { };
  "Mod+F".maximize-column = { };
  "Mod+Shift+F".fullscreen-window = { };
  "Mod+M".maximize-window-to-edges = { }; # maximiza sem os espaços nas bordas
  "Mod+Ctrl+F".expand-column-to-available-width = { }; # ocupa o espaço livre na tela
  "Mod+Y".center-column = { };
  "Mod+C".spawn = "${clipboard "copy" "c"}"; # copiar (ctrl+shift+c no kitty)
  "Mod+V".spawn = "${clipboard "paste" "v"}"; # colar (ctrl+shift+v no kitty)
  "Mod+Ctrl+C".center-visible-columns = { };

  "Mod+Minus".set-column-width = "-10%";
  "Mod+Equal".set-column-width = "+10%";
  "Mod+Shift+Minus".set-window-height = "-10%";
  "Mod+Shift+Equal".set-window-height = "+10%";

  "Mod+T".toggle-window-floating = { };
  "Mod+Shift+V".switch-focus-between-floating-and-tiling = { };
  "Mod+W".toggle-column-tabbed-display = { }; # coluna em abas

  "Print".screenshot = { }; # seleciona uma área
  "Ctrl+Print".screenshot-screen = { };
  "Alt+Print".screenshot-window = { };

  "Mod+Shift+E".quit = { }; # sai do Niri (pede confirmação)
  "Ctrl+Alt+Delete".quit = { };
  "Mod+Shift+P".spawn = call [ "monitors" ]; # desliga as telas (voltam ao mexer no teclado/mouse)
}
