{
  zramSwap = {
    # swap comprimido na ram: evita travadas quando a memória enche (não havia swap)
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };

  boot.kernel.sysctl = {
    # valores recomendados para zram (swap rápido, sem leitura antecipada)
    "vm.swappiness" = 180;
    "vm.page-cluster" = 0;
    "vm.watermark_boost_factor" = 0;
    "vm.watermark_scale_factor" = 125;
  };
}
