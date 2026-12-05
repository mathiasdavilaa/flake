{
  fileSystems."/mnt/ssd" = {
    # SSD de jogos (NVMe Kingston 1 TB, biblioteca da Steam)
    device = "/dev/disk/by-label/ssd";
    fsType = "ext4";
    options = [
      "noatime" # não grava a hora de cada leitura
      "nofail" # se o disco faltar, o sistema inicia mesmo assim
      "x-systemd.device-timeout=5s" # espera no máximo 5s pelo disco no boot
    ];
  };
}
