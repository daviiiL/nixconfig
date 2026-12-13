# home/

home-manager configuration, mirrors `system/`'s `localSystem.*` options pattern as `localHome.*`.

## Layout

- `programs/<category>/<tool>.nix` — one file per tool (or small related bundle)
  (`shell/`, `editors/`, `terminals/`, `browsers/`, `development/`, `communications/`,
  `cli/`, `documents/`, `gaming/`). Steam itself is a nixos module, so it lives in
  `system/packages/gaming/`. Interchangeable groups get a folder:
  `development/languages/<lang>.nix`
- `wm/` — whole desktop sessions, one toggle each: `hyprland/` (+ ags), `niri/`
  (+ quickshell), `gnome/`. `wayland.nix` is the userland shared by hyprland and
  niri (launchers, lock/idle, clipboard, apps) and has no toggle of its own
- `theme/` — theming (`base/` foundation, `catppuccin.nix`, `matugen.nix`,
  `ghostty-mocha.nix`). `catppuccin.nix` is not imported by `theme/default.nix`: its
  upstream module trips over a stale `programs.antigravity` option when vscode is on
- `platform/` — OS-specific glue (`darwin-applications.nix`)
- `default.nix` — imports everything and holds the shared host boilerplate
  (identity from the `host` arg, allowUnfree, overlays, stateVersion)

## Conventions

Every leaf declares `options.localHome.<path>.enable` (matching its file path, e.g.
`programs/cli/ripgrep.nix` → `localHome.programs.cli.ripgrep`) and gates its body
with `lib.mkIf cfg.enable`. Modules use plain `pkgs.<name>`; unstable pins live in
`overlays/default.nix`. `flake.nix` imports `home/` for every host; host files
only flip toggles, listed explicitly (no presets).

A module may `lib.mkDefault`-enable another only when it can't work without it
(e.g. `theme/matugen` → `theme.base`, `editors/nixvim` → `cli.ripgrep`). Bundles
of "usually wanted together" are not modules; each host file lists them itself.

## Carve-outs

Some programs are intentionally **not** managed by home-manager so `matugen` can
rewrite their configs at runtime — don't migrate those into home-manager.
