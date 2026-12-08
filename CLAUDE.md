# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

Personal NixOS flake (nixos-unstable + home-manager + import-tree) for one user, `mad`. The owner writes in Portuguese; code comments are short Portuguese one-liners placed on the same line, only where the option name doesn't explain itself.

## Commands

```sh
git add -A                                   # flakes only see files git knows about: stage new files before any nix command
nix flake check                              # evaluates every host (does NOT build home-manager files, so niri validate never runs)
nix build --no-link --print-out-paths .#nixosConfigurations.<host>.config.system.build.toplevel
nix fmt <files>                              # nixfmt; pass files explicitly (without args it waits on stdin)
nix flake update <input>                     # e.g. pulsar after pushing the shell repo
```

- Rebuilding needs sudo, which Claude can't run: build to verify, then tell the user to run `nrs` (fish alias: `git -C ~/flake add . && nh os switch`). `fc [msg]` commits and pushes; never commit unless asked.
- Both hosts are live now (`oase` desktop, `nixos` laptop) and share all of `system/` and `home/`: verify a shared change by building both toplevels, not only the desktop's.
- Build the home-manager activation package to catch errors in generated configs (e.g. `niri validate`); to try changes live without sudo: build `.#nixosConfigurations.<host>.config.home-manager.users.mad.home.activationPackage` and run `HOME_MANAGER_BACKUP_EXT=hm-backup <out>/activate`. niri reloads its config by itself.
- A refactor that should not change behavior is verified by comparing the toplevel store path before and after (identical path = identical system).
- `nix flake lock`/`update` can fail with GitHub API `HTTP error 403 ... rate limit exceeded` (anonymous requests from this IP). Workaround without a token: pin the input to an exact commit, which downloads the tarball without the API: `nix flake lock --override-input <input> github:<owner>/<repo>/<full-rev>` (the lock keeps the original URL, so a later `nix flake update <input>` follows the branch again).

## Layout and wiring

- `hosts/default.nix` maps config name → host folder, builds each with `mkHost`, and passes `self`, `inputs`, `username` as `specialArgs`. **The config name must equal that host's `networking.hostName`** so `nh os switch` picks it automatically. Current: `oase` = desktop, `nixos` = laptop. A host is only exposed once its folder has `hardware-configuration.nix`.
- Machine-specific things live in `hosts/<host>/` (NVIDIA, games SSD, USB hub udev rule, Secure Boot, Windows boot entry). Everything in `system/` and `home/` is shared by all hosts.
- `system/default.nix` and `home/default.nix` load whole folders with `inputs.import-tree`. Any `.nix` dropped in those folders is imported; anything whose name starts with `_` is skipped and must be imported explicitly (helpers, data, backups like `home/desktop/_backup/`).
- home-manager runs as a NixOS module with `useGlobalPkgs`, so `nixpkgs.config` (allowUnfree) applies to home packages too. HM modules get `inputs` via `extraSpecialArgs` and `osConfig` for system values.

## Niri (`home/desktop/niri/`)

Configured through the home-manager `wayland.windowManager.niri.settings` (Nix → KDL; `_props` = `key=value` properties, `_children` = repeated/ordered nodes like `window-rule`, `{ }` = bare node). `default.nix` assembles `_settings.nix`, `_outputs.nix` + `_rules.nix` (as `_children`) and `_binds.nix`; animations with GLSL shaders stay as raw KDL in `_animations.kdl` via `extraConfig`. The generated file is validated with `niri validate` at build time. The niri cursor reads `home.pointerCursor` from `home/desktop/cursor.nix`.

The desktop shell is Pulsar, the user's own Quickshell shell (`pulsar` input, `git+https://github.com/mathiasdavilaa/pulsar` — git, not `github:`, so `nix flake update pulsar` skips the rate-limited GitHub API; local clone at `~/Projects/shell`). `system/desktop/pulsar.nix` enables its NixOS module, which installs the `pulsar` command and starts it as the systemd user service `pulsar.service` with the niri session (no `spawn-at-startup`). Changes made in the clone reach the system only after a push and `nix flake update pulsar`. It is the launcher, wallpaper, notification server, polkit agent and the OSD for volume/brightness/media, so don't add programs for those roles. niri binds call its IPC by absolute path through the `call` helper in `_binds.nix` (`call [ "volume" "up" ]` → `pulsar call volume up`; the path is `lib.getExe osConfig.programs.pulsar.package`, passed from `default.nix`): launcher, wallpaper, settings, dashboard, volume, mic, play, brightness, monitors. `pulsar call help` lists the commands (source: `IpcHandler` in `shell/services/ShellState.qml` of the clone). `brightness` is DDC/CI only (external monitors, via the module's `ddc` option), so it does not drive a laptop backlight. Its wallpaper layer (`shell-wallpaper`) is sent to the backdrop by a rule in `_rules.nix`, and `layout.background-color = "transparent"` lets workspaces show it.

## Theme (matugen)

Colors are dynamic and live outside the flake: Pulsar runs matugen on the wallpaper with its own config and templates (`shell/matugen/` in the Pulsar repo), which write a colors file next to each app's config: kitty `colors.conf`, niri `colors.kdl`, GTK `gtk-{3,4}.0/matugen.css` (not `colors.css`: KDE leftovers use that name), Zed `themes/matugen.json`, Vesktop `themes/matugen.theme.css`, fish `themes/Matugen.theme`. These files are not managed by home-manager, so changing colors needs no rebuild. The flake only holds one include line per app (kitty `include`, niri `include optional=true` placed first with `lib.mkBefore` — optional because the HM build validates the config without the file next to it, first so the flake can override theme values (niri merges included files field by field but rejects two `layout` nodes in one file) —, GTK `@import`, fish `fish_config theme choose Matugen` guarded by `test -e`, Zed/Vesktop by theme name). fish and starship use the 16 terminal colors by name (`blue`, `red`…), so they follow kitty's palette live. Don't hardcode colors in app modules: theming a new app means a template + entry in Pulsar's `shell/matugen/config.toml` and the include line here. To regenerate by hand: `matugen -c ~/Projects/shell/shell/matugen/config.toml image <wallpaper> -m dark`.

Live reload after matugen runs: kitty via the template's `pkill -USR1 -x kitty` hook; niri, Zed (watches `themes/`) and Vesktop (watches its themes folder) by themselves; GTK apps only when reopened. Vesktop reads `enabledThemes` only at startup, so changing that list needs a Vesktop restart. Templates should lean on the scheme roles (`primary`, `secondary`, `tertiary`, containers): the fixed hues in `[config.custom_colors]` (red, green… for the terminal and diff/error meaning) are only harmonized slightly, and surfaces are near-black for every wallpaper, so an app themed mostly with them looks unchanged when the wallpaper changes.

## Gotchas

- `/boot` is the 200 MB EFI partition shared with Windows: Limine keeps only 5 generations (`maxGenerations`), and an activation script in `system/nix/nh.nix` deletes generations beyond the last 5 on every switch; `nh clean` frees the store daily.
- A nixpkgs package that is too old is bumped in place with `overrideAttrs` (new `src`; for Go, `vendorHash = lib.fakeHash` first, then the hash the build reports), with a comment saying why, so it can be dropped once nixpkgs catches up (e.g. `discordo` in `home/cli/packages.nix`).
- Vesktop is configured by the `nixcord` input (`home/apps/discord.nix`); its `~/.config/autostart/vesktop.desktop` is written by Vesktop itself, outside the flake, and can point at a garbage-collected store path after updates.
- Some home-manager configs are mutable merges (Zed `settings.json`, Sober's config edited by an activation script with jq), so old keys outside the flake survive rebuilds.
- SSH: `system/network/openssh.nix` is key-only (no passwords, no root); allowed keys are `openssh.authorizedKeys.keys` in `system/core/users.nix` (both machines', shared, so each can reach the other). `home/cli/ssh.nix` defines `ssh desktop` / `ssh laptop`, which go through Tailscale (`system/network/tailscale.nix`) to the MagicDNS names `oase` / `nixos` (= hostnames), on the same network (direct LAN path) or away. `services.resolved` is on so Tailscale and NetworkManager share DNS: without it tailscaled writes `/etc/resolv.conf` directly and NetworkManager overwrites it on network changes; the same `id_ed25519` keys (titled `desktop` and `laptop`) are the only ones on the user's GitHub account, which git uses over SSH (`url."git@github.com:".insteadOf`).
- `README.md` is the user-facing doc of this repo; keep its host names, commands and theme section in step with changes.
