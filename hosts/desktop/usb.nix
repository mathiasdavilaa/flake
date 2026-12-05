{
  # hub usb (0a05:7211, com os receptores 2.4GHz do mouse e do teclado) não acorda
  # sozinho quando um dispositivo conecta, então nunca deixa ele suspender
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="0a05", ATTR{idProduct}=="7211", ATTR{power/control}="on"
  '';
}
