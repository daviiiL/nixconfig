{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.programs.gaming.protonplus;
in {
  options.localHome.programs.gaming.protonplus.enable =
    lib.mkEnableOption "protonplus gui for managing extra proton versions";

  config = lib.mkIf cfg.enable {
    home.packages = [pkgs.protonplus];
  };
}
