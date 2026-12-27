{
  config,
  lib,
  ...
}: let
  cfg = config.localSystem.services.fwupd;
in {
  options.localSystem.services.fwupd = {
    enable = lib.mkEnableOption "fwupd firmware updates (lvfs)";
  };

  config = lib.mkIf cfg.enable {
    services.fwupd.enable = true;
  };
}
