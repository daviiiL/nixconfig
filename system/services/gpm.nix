{
  config,
  lib,
  ...
}: let
  cfg = config.localSystem.services.gpm;
in {
  options.localSystem.services.gpm = {
    enable = lib.mkEnableOption "gpm mouse support on the linux console (tty)";
  };

  config = lib.mkIf cfg.enable {
    services.gpm.enable = true;
  };
}
