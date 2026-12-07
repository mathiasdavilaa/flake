{
  gtk = {
    enable = true;
    gtk3.extraConfig.gtk-application-prefer-dark-theme = true;
    gtk3.extraCss = ''@import "matugen.css";''; # cores do wallpaper (matugen da pulsar), lidas ao abrir o app
    gtk4.extraCss = ''@import "matugen.css";'';
  };

  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark"; # apps gtk4/libadwaita no modo escuro
}
