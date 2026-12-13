{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localSystem.packages.gaming.steam;
in {
  options.localSystem.packages.gaming.steam.enable =
    lib.mkEnableOption "steam with ge-proton and protontricks";

  config = lib.mkIf cfg.enable {
    # no openFirewall options set: remote play, lan transfers and dedicated server stay closed
    programs.steam = {
      enable = true;
      extraCompatPackages = [pkgs.proton-ge-bin];
      protontricks.enable = true;
    };
  };
}
