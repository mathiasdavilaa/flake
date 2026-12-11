{
  # teclado com vendor 3151 (usb e bluetooth): libera o hidraw para o usuário logado,
  # para o configurador web/app conseguir falar com ele sem root
  services.udev.extraRules = ''
    KERNEL=="hidraw*", ATTRS{idVendor}=="3151", MODE="0660", TAG+="uaccess"
    KERNEL=="hidraw*", KERNELS=="0005:3151:*", MODE="0660", TAG+="uaccess"
  '';
}
