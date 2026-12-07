# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

Personal NixOS flake (nixos-unstable + home-manager + import-tree) for one user, `mad`. The owner writes in Portuguese; code comments are short Portuguese one-liners placed on the same line, only where the option name doesn't explain itself.

## Commands

```sh
git add -A                                   # flakes only see files git knows about: stage new files before any nix command
nix flake check                              # evaluates every host (does NOT build home-manager files, so niri validate never runs)
nix build --no-link --print-out-paths .#nixosConfigurations.<host>.config.system.build.toplevel
nix fmt <files>                              # nixfmt; pass files explicitly (without args it waits on stdin)
nix flake update <input>                     # e.g. tracing after changing the theme repo
```

- Rebuilding needs sudo, which Claude can't run: build to verify, then tell the user to run `nrs` (fish alias: `git -C ~/flake add . && nh os switch`). `fc [msg]` commits and pushes; never commit unless asked.
- Build the home-manager activation package to catch errors in generated configs (e.g. `niri validate`); to try changes live without sudo: build `.#nixosConfigurations.<host>.config.home-manager.users.mad.home.activationPackage` and run `HOME_MANAGER_BACKUP_EXT=hm-backup <out>/activate`. niri reloads its config by itself.
- A refactor that should not change behavior is verified by comparing the toplevel store path before and after (identical path = identical system).

## Layout and wiring

- `hosts/default.nix` maps config name → host folder, builds each with `mkHost`, and passes `self`, `inputs`, `username` as `specialArgs`. **The config name must equal that host's `networking.hostName`** so `nh os switch` picks it automatically. Current: `oase` = desktop, `nixos` = laptop. A host is only exposed once its folder has `hardware-configuration.nix`.
- Machine-specific things live in `hosts/<host>/` (NVIDIA, games SSD, USB hub udev rule, Secure Boot, Windows boot entry). Everything in `system/` and `home/` is shared by all hosts.
- `system/default.nix` and `home/default.nix` load whole folders with `inputs.import-tree`. Any `.nix` dropped in those folders is imported; anything whose name starts with `_` is skipped and must be imported explicitly (helpers, data, backups like `home/desktop/_backup/`).
- home-manager runs as a NixOS module with `useGlobalPkgs`, so `nixpkgs.config` (allowUnfree) applies to home packages too. HM modules get `inputs` via `extraSpecialArgs` and `osConfig` for system values.

## Niri (`home/desktop/niri/`)

Configured through the home-manager `wayland.windowManager.niri.settings` (Nix → KDL; `_props` = `key=value` properties, `_children` = repeated/ordered nodes like `window-rule`, `{ }` = bare node). `default.nix` assembles `_settings.nix`, `_outputs.nix` + `_rules.nix` (as `_children`) and `_binds.nix`; animations with GLSL shaders stay as raw KDL in `_animations.kdl` via `extraConfig`. The generated file is validated with `niri validate` at build time. The niri cursor reads `home.pointerCursor` from `home/desktop/cursor.nix`.

The desktop shell is Pulsar, the user's own Quickshell shell (`pulsar` input, `github:mathiasdavilaa/pulsar`; local clone at `~/Projects/shell`). `system/desktop/pulsar.nix` enables its NixOS module, which installs the `pulsar` command and starts it as the systemd user service `pulsar.service` with the niri session (no `spawn-at-startup`). Changes made in the clone reach the system only after a push and `nix flake update pulsar`. It is the launcher, wallpaper, notification server and polkit agent, so don't add programs for those roles. niri binds call its CLI by absolute path (`pulsar call launcher`, `pulsar call wallpaper`; `lib.getExe osConfig.programs.pulsar.package` passed from `default.nix` into `_binds.nix`). Its wallpaper layer (`shell-wallpaper`) is sent to the backdrop by a rule in `_rules.nix`, and `layout.background-color = "transparent"` (overriding the theme's black) lets workspaces show it.

## Theme

Colors come only from the Tracing theme (`tracing` input, `github:mathiasdavilaa/tracing-theme`, `flake = false`; local clone at `~/Projects/theme`, ports generated there by `scripts/build.py` from templates). `home/desktop/theme.nix` links each app's port into its config folder and asserts the ports exist; each app then only has one include line (kitty `include`, niri `include optional=true` placed first with `lib.mkBefore` — optional because the HM build validates the config without the file next to it, first so the flake can override theme values (niri merges included files field by field but rejects two `layout` nodes in one file) —, GTK `@import`, fish `fish_config theme choose`, Zed/Vesktop by theme name). Starship has no include, so its palette is read from the port with `importTOML`. Don't hardcode colors in app modules: theming a new app means adding a port to the theme repo, a line in `theme.nix`, and the include.

## Gotchas

- `/boot` is the 200 MB EFI partition shared with Windows: Limine keeps only 5 generations (`maxGenerations`), and an activation script in `system/nix/nh.nix` deletes generations beyond the last 5 on every switch; `nh clean` frees the store daily.
- Some home-manager configs are mutable merges (Zed `settings.json`, Sober's config edited by an activation script with jq), so old keys outside the flake survive rebuilds.
