{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.programs.cli.gptfdisk;
in {
  options.localHome.programs.cli.gptfdisk.enable =
    lib.mkEnableOption "gptfdisk (gdisk, sgdisk, cgdisk) gpt partitioning";

  config = lib.mkIf cfg.enable {
    home.packages = [pkgs.gptfdisk];
  };
}
