{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.programs.engineering.bambu-studio;
in {
  options.localHome.programs.engineering.bambu-studio.enable =
    lib.mkEnableOption "bambu studio slicer (gui + headless cli)";

  config = lib.mkIf cfg.enable {
    home.packages = [pkgs.bambu-studio];
  };
}
