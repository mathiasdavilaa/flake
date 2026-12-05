# Como conectar de outro computador:
#   1. No outro PC: `ssh-keygen -t ed25519` e copie o conteúdo de ~/.ssh/id_ed25519.pub
#   2. Cole a chave em `openssh.authorizedKeys.keys` do usuário (system/core/users.nix) e rode o rebuild
#   3. Conecte: `ssh mad@<ip-deste-pc>` (veja o IP com `ip -br -4 addr`)
#   Fora de casa: use o Tailscale (`services.tailscale.enable = true;`) e o IP 100.x.y.z dele.
{
  services.openssh = {
    enable = true; # abre a porta 22 no firewall automaticamente
    settings = {
      PasswordAuthentication = false; # só entra com chave SSH
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };
}
