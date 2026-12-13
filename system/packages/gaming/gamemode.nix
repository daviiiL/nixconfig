{
  config,
  lib,
  host,
  ...
}: let
  cfg = config.localSystem.packages.gaming.gamemode;
in {
  options.localSystem.packages.gaming.gamemode.enable =
    lib.mkEnableOption "gamemode daemon (cap_sys_nice wrapper); adds the host user to the gamemode group";

  config = lib.mkIf cfg.enable {
    programs.gamemode.enable = true;

    # renice only applies to members of this group
    users.users.${host.user}.extraGroups = ["gamemode"];
  };
}
