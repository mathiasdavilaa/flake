# flake

My NixOS config. Running on my desktop with niri, home-manager and import-tree.

Still putting it together, so it changes a lot.

## Layout

```
hosts/      per-machine stuff (only the desktop for now)
system/     NixOS: boot, user, locale, network, nix, hardware, niri, login, steam, flatpak
home/       home-manager
  desktop/  niri, fonts and cursor
  apps/     GUI apps (zen, zed, kitty, vesktop, ...)
  shell/    fish and starship
  cli/      git, ssh, yazi and terminal packages
  dev/      rust, claude code, opencode
assets/     non-nix files (vesktop theme)
```

Any `.nix` file dropped into those folders gets picked up by import-tree.
Files starting with `_` are skipped, they're meant to be imported by another file.

## Usage

```sh
git clone https://github.com/mathiasdavilaa/flake.git ~/flake
sudo nixos-rebuild switch --flake ~/flake#nixos
```

Swap `hosts/desktop/hardware-configuration.nix` for your own first.
The user (`mad`) is set in `hosts/default.nix`.

After the first build:

- `nrs` stages everything and rebuilds (`git add .` + `nh os switch`)
- `fc [message]` commits and pushes to GitHub (defaults to "flake commit")

nh cleans up old generations every week and keeps the last 5.
