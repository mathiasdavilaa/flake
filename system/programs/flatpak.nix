{ inputs, ... }:
{
  imports = [ inputs.nix-flatpak.nixosModules.nix-flatpak ];

  services.flatpak = {
    enable = true;
    packages = [
      "org.vinegarhq.Sober" # Roblox (só existe como flatpak)
      "com.spotify.Client"
    ];
    uninstallUnmanaged = false; # não remove flatpaks instalados à mão

    overrides.settings."org.vinegarhq.Sober".Environment = {
      # cache de shaders maior: menos travadas
      __GL_SHADER_DISK_CACHE_SIZE = "12000000000";
      __GL_SHADER_DISK_CACHE_SKIP_CLEANUP = "1";
    };
  };
}
