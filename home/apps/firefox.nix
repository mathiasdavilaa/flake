# temporário: firefox como navegador padrão no lugar do zen (para voltar, apague este arquivo e ligue setAsDefaultBrowser em zen-browser.nix)
let
  handlers = [
    "text/html"
    "application/xhtml+xml"
    "x-scheme-handler/http"
    "x-scheme-handler/https"
    "x-scheme-handler/about"
    "x-scheme-handler/unknown"
  ];
in
{
  programs.firefox.enable = true;

  xdg.mimeApps = {
    enable = true;
    defaultApplications =
      builtins.listToAttrs (
        map (type: {
          name = type;
          value = [ "firefox.desktop" ];
        }) handlers
      )
      // {
        # estavam no mimeapps.list antigo (fora do flake), que o home-manager substitui
        "x-scheme-handler/discord" = [ "vesktop.desktop" ];
        "x-scheme-handler/claude-cli" = [ "claude-code-url-handler.desktop" ];
      };
  };
}
