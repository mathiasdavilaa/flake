{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    brightnessctl # brilho da tela (teclas XF86MonBrightness)
    playerctl # play/pause/próxima (teclas de mídia)
    wl-clipboard # wl-copy e wl-paste
  ];
}
