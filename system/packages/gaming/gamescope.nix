{
  config,
  lib,
  ...
}: let
  cfg = config.localSystem.packages.gaming.gamescope;
in {
  options.localSystem.packages.gaming.gamescope.enable =
    lib.mkEnableOption "gamescope compositor (no cap_sys_nice wrapper)";

  config = lib.mkIf cfg.enable {
    programs.gamescope.enable = true;
  };
}
