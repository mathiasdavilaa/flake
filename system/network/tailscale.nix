# Rede privada entre os meus computadores (SSH de fora de casa sem abrir portas no roteador).
# Primeira vez: `sudo tailscale up` e entre na conta pelo link que aparecer.
{
  services.tailscale = {
    enable = true;
    openFirewall = true; # porta UDP do tailscale, para conexão direta em vez de relay
  };
}
