{
  config,
  lib,
  ...
}: let
  cfg = config.localSystem.packages.gaming.ntsync;
in {
  options.localSystem.packages.gaming.ntsync.enable =
    lib.mkEnableOption "ntsync kernel module for proton";

  config = lib.mkIf cfg.enable {
    boot.kernelModules = ["ntsync"];
  };
}
