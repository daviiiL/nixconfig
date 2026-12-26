{
  config,
  lib,
  ...
}: let
  cfg = config.localHome.programs.cli.jq;
in {
  options.localHome.programs.cli.jq.enable =
    lib.mkEnableOption "jq json processor";

  config = lib.mkIf cfg.enable {
    programs.jq.enable = true;
  };
}
