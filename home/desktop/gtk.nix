{
  gtk = {
    enable = true;
    gtk3.extraConfig.gtk-application-prefer-dark-theme = true;
    gtk3.extraCss = ''@import "tracing.css";''; # cores do tema (home/desktop/theme.nix)
    gtk4.extraCss = ''@import "tracing.css";'';
  };

  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark"; # apps gtk4/libadwaita no modo escuro
}
