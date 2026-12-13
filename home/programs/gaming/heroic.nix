{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.programs.gaming.heroic;
in {
  options.localHome.programs.gaming.heroic.enable =
    lib.mkEnableOption "heroic launcher for epic and gog";

  config = lib.mkIf cfg.enable {
    home.packages = [pkgs.heroic];
  };
}
