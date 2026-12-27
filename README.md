# daviiiL's nix config

Machine specific Nix config flake.

## history

This repo has been restructured enough times to have ancestors:

- [nixconfig-legacy](https://github.com/daviiiL/nixconfig-legacy): prev nix dotfiles.
- [nixconfig-darwin](https://github.com/daviiiL/nixconfig-darwin): old darwin dotfiles 

`linux-trim-generations.sh` is grabbed from the official nix website 

## hosts

| host | desc | category |
| --- | --- | --- |
| wndr | desktop | nixos |
| portal | laptop | nixos |
| invictia | laptop | nixos |
| fae | laptop | nixos |
| neptune | laptop | darwin |
| mars | home-manager only | home |

## layout

```sh
.
├── flake.nix      # inputs, imports flake/
├── flake          # flake-parts modules: hosts attrset, checks, devshell, install app
├── overlays       # package pins 
├── hosts          # per-host entrypoint
├── system         # sys-level 
├── home           # userspace home manager
├── sh-scripts     # install, generation trimming, corsair hidraw perms
└── assets         # wallpapers
```

## commands

```sh
nixrebuild    # sudo nixos-rebuild/darwin-rebuild switch 
nixupdate     # nix flake update
switchhome    # home-manager switch
homenews      # home-manager news
nix fmt .     # alejandra (needs a path; bare `nix fmt` reads stdin)
```

The first four are zsh functions. Subs in the nixconfig location when ran; falls back to `~/.config/nixconfig`.
On linux, `nixupdate` with no args skips the darwin-only inputs.

New files must be `git add`ed (or `git add -N`) before the flake sees them.

Fresh NixOS installs go through `sh-scripts/install.sh` (disko layout, LUKS passphrase
in `/tmp/disko-password`). On the live iso, clone the repo and run `nix run .#install`,
or pipe it from github:

```sh
curl -fsSL https://raw.githubusercontent.com/daviiiL/nixconfig/main/sh-scripts/install.sh | sudo bash
```

## channels

Stable channel (26.11) for all hosts, nix-darwin included. `nixpkgs-unstable` is only
followed by ags, quickshell, and qml-niri.
`overlays/default.nix` defines all the overlays for the package exceptions. 

### overlay notes

- run unraid-usb-creator in shell without sudo. The wrapper will ask for user password for sudo.

## modules

Each module is an `enable` toggle under `localSystem.*` (`system/`) or `localHome.*` (`home/`).
No presets; host files set toggles explicitly.

### system

| category | covers |
| --- | --- |
| core | boot, secure boot, locale, network, nix settings, shell, user |
| hardware | laptop, audio, power, bluetooth, sensors, caffeinated (no sleep), graphics, intel arc, nvidia, kvm |
| packages | core, fonts, theme, microvm, docker, niri, hyprland, gaming (steam, gamemode, gamescope, ntsync) |
| security | doas, apparmor, firewall, dma protection |
| services | gnome, printing, greetd, flatpak, fwupd, input methods, webcam |
| darwin | settings, defaults, security, packages, homebrew (lives in `system/hardware/darwin/`) |
| disko | declarative disk layout for fresh installs (luks2 + btrfs) |
| cachix | binary caches |

Vendor hardware goes in the host's `hardware` list in `flake/hosts.nix` as a
[nixos-hardware](https://github.com/NixOS/nixos-hardware) module name.

### home

| category | covers |
| --- | --- |
| programs | shell, cli, editors, terminals, browsers, development, communications, documents, gaming, engineering, utilities |
| wm | full sessions: gnome, hyprland (ags), niri (quickshell) |
| theme | base, matugen, ghostty-mocha |
| platform | darwin GUI app linking |

Conventions: `home/README.md`.

## credits

fufexan, ryan4yin, and misterio77.
Specific docs are generated with the help of anthropic.
