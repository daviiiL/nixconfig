{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.programs.utilities.unraid-usb-creator;
in {
  options.localHome.programs.utilities.unraid-usb-creator.enable =
    lib.mkEnableOption "unraid usb creator (appimage, x86_64-linux only)";

  config = lib.mkIf cfg.enable {
    home.packages = [pkgs.unraid-usb-creator];
  };
}
