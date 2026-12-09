# App oficial do Claude (beta de Linux), empacotado do .deb do repositório apt da Anthropic.
# Atualizar: versão nova em https://downloads.claude.ai/claude-desktop/apt/stable/dists/stable/main/binary-amd64/Packages
# (campos Version e SHA256), trocar `version` e `hash` abaixo.
{ pkgs, ... }:
let
  version = "18.35363.2";

  app = pkgs.stdenvNoCC.mkDerivation {
    pname = "claude-desktop-unwrapped";
    inherit version;
    src = pkgs.fetchurl {
      url = "https://downloads.claude.ai/claude-desktop/apt/stable/pool/main/c/claude-desktop/claude-desktop_${version}_amd64.deb";
      sha256 = "524f1235f3d5b49bcd7351569def75c5744155d81db4f1c2d05c42e94f40ea40";
    };
    nativeBuildInputs = [ pkgs.dpkg ];
    unpackPhase = "dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner"; # sem o setuid do chrome-sandbox
    installPhase = ''
      mkdir -p $out
      cp -r usr/lib usr/share $out/
      rm -rf $out/share/lintian $out/share/doc
    '';
    dontPatchELF = true;
    dontStrip = true;
  };

  # roda dentro de um FHS (como no Debian): o app e o Claude Code que ele baixa esperam /usr/lib
  claude-desktop = pkgs.buildFHSEnv {
    pname = "claude-desktop";
    inherit version;
    targetPkgs =
      pkgs: with pkgs; [
        app
        alsa-lib
        at-spi2-atk
        at-spi2-core
        bubblewrap
        cacert
        cairo
        cups
        dbus
        expat
        glib
        gtk3
        libappindicator-gtk3 # ícone na bandeja
        libdrm
        libgbm
        libGL
        libnotify
        libsecret # login salvo no gnome-keyring
        libuuid
        libx11
        libxcb
        libxcomposite
        libxdamage
        libxext
        libxfixes
        libxkbcommon
        libxrandr
        libxshmfence
        libxtst
        nspr
        nss
        openssh
        pango
        pipewire
        socat
        systemd # libudev
        vulkan-loader
        xdg-utils
      ];
    runScript = "/usr/lib/claude-desktop/claude-desktop --password-store=gnome-libsecret"; # no niri o Electron não detecta o keyring e cai no basic_text (pede aprovação a cada abertura)
    extraInstallCommands = ''
      mkdir -p $out/share
      cp -r ${app}/share/applications ${app}/share/icons ${app}/share/pixmaps $out/share/
    '';
  };
in
{
  home.packages = [ claude-desktop ];

  xdg.mimeApps.defaultApplications."x-scheme-handler/claude" = [ "com.anthropic.Claude.desktop" ]; # login volta do navegador para o app
}
