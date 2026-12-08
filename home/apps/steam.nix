{
  # a steam processa os shaders vulkan (fossilize) com poucos núcleos por padrão: usa os 12 da cpu
  home.file.".local/share/Steam/steam_dev.cfg".text = ''
    unShaderBackgroundProcessingThreads 12
  '';
}
