# flake

My NixOS config for my desktop (`oase`) and laptop (`nixos`), sharing one setup built on niri, home-manager and import-tree.

Still putting it together, so it changes a lot.

## Layout

```
hosts/      per-machine stuff (desktop: nvidia, games ssd, steam; laptop)
system/     NixOS: boot, user, locale, network (ssh, tailscale), nix, hardware (disks), niri, login, pulsar, flatpak
home/       home-manager
  desktop/     niri, gtk, fonts and cursor
  essentials/  the basics: media viewers, file managers, archives, automounting usb drives
  apps/        GUI apps (zen, zed, ghostty, vesktop, ...)
  shell/       fish and starship
  cli/         git, ssh, yazi and terminal packages
  dev/         rust, claude code, opencode
assets/     non-nix files (vesktop system24 theme)
```

Any `.nix` file dropped into those folders gets picked up by import-tree.
Files starting with `_` are skipped, they're meant to be imported by another file.

## Hosts

| Machine | Folder | Config name (= hostname) |
|---|---|---|
| desktop | `hosts/desktop` | `oase` |
| laptop | `hosts/laptop` | `nixos` |

The config name, not the folder, is what goes after `#`. It must match the machine's
`networking.hostName`, so `nh os switch` finds it on its own.
The user (`mad`) is set in `hosts/default.nix`.

## Usage

```sh
git clone https://github.com/mathiasdavilaa/flake.git ~/flake
sudo nixos-rebuild switch --flake ~/flake#oase
```

Swap `hosts/desktop/hardware-configuration.nix` for your own first.

On the laptop, generate its hardware config, stage it (flakes only see files git knows about) and build `#nixos`:

```sh
nixos-generate-config --show-hardware-config > ~/flake/hosts/laptop/hardware-configuration.nix
git -C ~/flake add -A
sudo nixos-rebuild switch --flake ~/flake#nixos
```

A host only shows up in the flake once its folder has a `hardware-configuration.nix`.
To add another one, create `hosts/<name>/` and add it to the list in `hosts/default.nix`
(the name must match its `networking.hostName`).

After the first build:

- `nrs` stages everything and rebuilds (`git add .` + `nh os switch`)
- `fc [message]` commits and pushes to GitHub (defaults to "flake commit")

Only the last 5 generations are kept: older ones are dropped on every switch, and nh clears the store daily.

## Desktop shell

[Pulsar](https://github.com/mathiasdavilaa/pulsar), my own Quickshell shell, comes in as the `pulsar` flake input
and starts with the niri session. It's the launcher (`Mod+Space`), wallpaper picker,
notifications and polkit agent. After pushing changes to it: `nix flake update pulsar`.

## Theme

Apps use their own default colors: this flake doesn't include the wallpaper colors Pulsar generates with
[matugen](https://github.com/InioX/matugen). fish and starship use the terminal's colors by name, so they follow Ghostty.

## Remote access

SSH only takes keys (listed in `system/core/users.nix`). Tailscale connects the machines from anywhere:
after `sudo tailscale up` on both, `ssh desktop` and `ssh laptop` reach each other on the same network or away.
