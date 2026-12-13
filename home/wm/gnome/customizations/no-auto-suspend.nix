{
  config,
  lib,
  ...
}: let
  cfg = config.localHome.wm.gnome.customizations.no-auto-suspend;
in {
  options.localHome.wm.gnome.customizations.no-auto-suspend.enable =
    lib.mkEnableOption "no automatic suspend on ac power (screen still blanks)";

  config = lib.mkIf cfg.enable {
    dconf.settings."org/gnome/settings-daemon/plugins/power".sleep-inactive-ac-type = "nothing";
  };
}
