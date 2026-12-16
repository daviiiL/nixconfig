{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.programs.engineering.blender;
in {
  options.localHome.programs.engineering.blender.enable =
    lib.mkEnableOption "blender 3d suite";

  config = lib.mkIf cfg.enable {
    home.packages = [pkgs.blender];
  };
}
