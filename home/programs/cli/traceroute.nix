{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.programs.cli.traceroute;
in {
  options.localHome.programs.cli.traceroute.enable =
    lib.mkEnableOption "traceroute network path tracer";

  # nixpkgs traceroute is linux-only; macos ships its own in /usr/sbin
  config = lib.mkIf cfg.enable {
    home.packages = lib.optionals pkgs.stdenv.hostPlatform.isLinux [pkgs.traceroute];
  };
}
