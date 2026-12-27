## Hosts

Identity (`user`, `system`, `kind`, plus optional `stateVersion`,
`systemStateVersion`, `hardware`) for every host is the `hosts` attrset in
`flake/hosts.nix`; host files get it as the `host` module argument. `system/default.nix`
sets the hostname and system stateVersion from it, so host files don't.
`systemStateVersion` is only for darwin hosts (nix-darwin's integer counter);
nixos hosts use `stateVersion`.

| host    | dir      | kind   |
| ------- | -------- | ------ |
| desktop | wndr     | nixos  |
| laptop  | portal   | nixos  |
| laptop  | invictia | nixos  |
| laptop  | fae      | nixos  |
| laptop  | neptune  | darwin |
| home-manager only | mars | home |

## file structure

```filesystem
.
└── hostname
    ├── configuration.nix          # localSystem.* toggles only (flake/hosts.nix imports system/ + hardware)
    ├── hardware-configuration.nix # nixos hosts; optional (no fileSystems when localSystem.disko is on)
    └── home.nix                   # localHome.* toggles only (flake/hosts.nix imports home/)
```
