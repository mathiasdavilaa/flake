# flake

Minha config do NixOS. Uso no desktop, com niri, home-manager e import-tree.

Ainda tô montando, então muda bastante.

## Estrutura

```
hosts/      configs de cada máquina (por enquanto só o desktop)
system/     NixOS: boot, usuário, idioma, rede, nix, hardware, niri, login, steam, flatpak
home/       home-manager
  desktop/  niri, fontes e cursor
  apps/     programas com janela (zen, zed, kitty, vesktop, ...)
  shell/    fish e starship
  cli/      git, ssh, yazi e pacotes de terminal
  dev/      rust, claude code, opencode
assets/     o que não é nix (tema do vesktop)
```

Qualquer `.nix` que cair dentro dessas pastas é carregado sozinho pelo import-tree.
Arquivo que começa com `_` não é carregado direto, serve pra ser importado por outro.

## Usando

```sh
git clone https://github.com/mathiasdavilaa/flake.git ~/flake
sudo nixos-rebuild switch --flake ~/flake#nixos
```

Antes, troque o `hardware-configuration.nix` em `hosts/desktop` pelo da sua máquina.
O usuário (`mad`) fica em `hosts/default.nix`.

Depois da primeira vez:

- `nrs` põe tudo em stage e faz o rebuild (`git add .` + `nh os switch`)
- `fc [mensagem]` commita e manda pro GitHub (sem mensagem vai "flake commit")

O nh limpa as gerações antigas toda semana e deixa só as 5 últimas.
