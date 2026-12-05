# flake

My NixOS config. Running on my desktop with niri, home-manager and import-tree.

Still putting it together, so it changes a lot.

## Layout

```
hosts/      per-machine stuff (desktop, laptop)
system/     NixOS: boot, user, locale, network, nix, hardware, niri, login, steam, flatpak
home/       home-manager
  desktop/  niri, fonts and cursor
  apps/     GUI apps (zen, zed, kitty, vesktop, ...)
  shell/    fish and starship
  cli/      git, ssh, yazi and terminal packages
  dev/      rust, claude code, opencode
assets/     non-nix files (vesktop system24 theme)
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

On the laptop, generate its hardware config and build `#laptop` instead:

```sh
nixos-generate-config --show-hardware-config > ~/flake/hosts/laptop/hardware-configuration.nix
sudo nixos-rebuild switch --flake ~/flake#laptop
```

A host only shows up in the flake once its folder has a `hardware-configuration.nix`.
To add another one, create `hosts/<name>/` and add it to the list in `hosts/default.nix`
(the name must match its `networking.hostName`).

## Theme

Everything uses [Tracing](https://github.com/mathiasdavilaa/tracing-theme), my own theme.
It comes in as the `tracing` flake input, and `home/desktop/theme.nix` links each of its ports
into the app's config folder, so every app only needs one `include` line.
After changing the theme repo: `nix flake update tracing`.

To theme a new app: add its port to the theme repo, list it in `theme.nix`
and include it from the app's config.

After the first build:

- `nrs` stages everything and rebuilds (`git add .` + `nh os switch`)
- `fc [message]` commits and pushes to GitHub (defaults to "flake commit")

Only the last 5 generations are kept: older ones are dropped on every switch, and nh clears the store daily.
