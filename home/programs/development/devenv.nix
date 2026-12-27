{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.programs.development.devenv;
in {
  options.localHome.programs.development.devenv.enable =
    lib.mkEnableOption "devenv (declarative per-project dev environments)";

  # this package doesn't compile due to an outdated dep in nixpkgs-unstable
  # 08188e72 (2026-12-26): devenv 2.4.0 bundles nix 2.35, whose nix-fetchers
  # doesn't build against libgit2 2.0.0. disabled on every host until fixed.
  config = lib.mkIf cfg.enable {
    home.packages = [pkgs.devenv];
  };
}
