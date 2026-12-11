{ pkgs, ... }:
{
  # teclado com vendor 3151 (usb e bluetooth): libera o hidraw para o usuário logado,
  # para o configurador web/app (e o via-tui) conseguir falar com ele sem root.
  # Vai num arquivo 70-*.rules e não em extraRules: extraRules vira 99-local.rules,
  # que roda depois do 73-seat-late.rules, e aí o TAG+="uaccess" chega tarde demais.
  services.udev.packages = [
    (pkgs.writeTextDir "lib/udev/rules.d/70-epomaker-keyboard.rules" ''
      KERNEL=="hidraw*", ATTRS{idVendor}=="3151", MODE="0660", TAG+="uaccess"
      KERNEL=="hidraw*", KERNELS=="0005:3151:*", MODE="0660", TAG+="uaccess"
    '')
  ];
}
