# daviiiL's nix config

Machine specific Nix config flake.

## history

This repo has been restructured enough times to have ancestors:

- [nixconfig-legacy](https://github.com/daviiiL/nixconfig-legacy): prev nix dotfiles.
- [nixconfig-darwin](https://github.com/daviiiL/nixconfig-darwin): old darwin dotfiles

`linux-trim-generations.sh` is grabbed from the official nix website

## hosts

| host     | desc              | category |
| -------- | ----------------- | -------- |
| wndr     | desktop           | nixos    |
| portal   | laptop            | nixos    |
| invictia | laptop            | nixos    |
| fae      | laptop            | nixos    |
| neptune  | laptop            | darwin   |
| mars     | home-manager only | home     |

## layout

```sh
.
├── flake.nix      # inputs
├── flake          # flake-parts modules
├── overlays       # package pins
├── hosts          # per-host entrypoint
├── system         # sys-level
├── home           # userspace home manager
├── sh-scripts     # sh scripts
└── assets         # static assets
```

## Per-host install script (disko, lanzaboot)

```shell
# only availabel for some hosts; hardware-configuration.nix must be update
# wipes the drive and follows a set template

nix --experimental-features 'nix-command flakes' run .#install

```

## zsh aliases

```sh
nixrebuild    # sudo nixos-rebuild/darwin-rebuild switch
nixupdate     # nix flake update
switchhome    # home-manager switch
homenews      # home-manager news
```

On linux, `nixupdate` with no args skips darwin only inputs.

### overlay notes

- run unraid-usb-creator in shell without sudo. The wrapper will ask for user password for sudo.

### system

| category | covers                                                                                             |
| -------- | -------------------------------------------------------------------------------------------------- |
| core     | boot, secure boot, locale, network, nix settings, shell, user                                      |
| hardware | laptop, audio, power, bluetooth, sensors, caffeinated (no sleep), graphics, intel arc, nvidia, kvm |
| packages | core, fonts, theme, microvm, docker, niri, hyprland, gaming (steam, gamemode, gamescope, ntsync)   |
| security | doas, apparmor, firewall, dma protection                                                           |
| services | gnome, printing, greetd, flatpak, fwupd, input methods, webcam                                     |
| darwin   | settings, defaults, security, packages, homebrew (lives in `system/hardware/darwin/`)              |
| disko    | declarative disk layout for fresh installs (luks2 + btrfs)                                         |
| cachix   | binary caches                                                                                      |

Vendor hardware goes in the host's `hardware` list in `flake/hosts.nix` as a
[nixos-hardware](https://github.com/NixOS/nixos-hardware) module name.

### home

| category | covers                                                                                                           |
| -------- | ---------------------------------------------------------------------------------------------------------------- |
| programs | shell, cli, editors, terminals, browsers, development, communications, documents, gaming, engineering, utilities |
| wm       | full sessions: gnome, hyprland (ags), niri (quickshell)                                                          |
| theme    | base, matugen, ghostty-mocha                                                                                     |
| platform | darwin GUI app linking                                                                                           |

Conventions: `home/README.md`.

## credits

fufexan, ryan4yin, and misterio77.
Markdown docs in this repo are largely updated by AI and reviewed manually.
