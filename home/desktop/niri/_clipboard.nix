# Copiar/colar universal: Ctrl+Shift+C/V no terminal (ghostty) e Ctrl+C/V nos outros apps
{ pkgs }:
action: key:
pkgs.writeShellScript "niri-${action}" ''
  app="$(${pkgs.niri}/bin/niri msg --json focused-window | ${pkgs.jq}/bin/jq -r '.app_id // empty')"
  if [ "$app" = "com.mitchellh.ghostty" ]; then
    exec ${pkgs.wtype}/bin/wtype -M ctrl -M shift -k ${key} -m shift -m ctrl
  else
    exec ${pkgs.wtype}/bin/wtype -M ctrl -k ${key} -m ctrl
  fi
''
