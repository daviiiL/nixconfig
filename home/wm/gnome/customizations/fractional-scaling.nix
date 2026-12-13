{
  config,
  lib,
  ...
}: let
  cfg = config.localHome.wm.gnome.customizations.fractional-scaling;
in {
  options.localHome.wm.gnome.customizations.fractional-scaling.enable =
    lib.mkEnableOption "mutter fractional scaling (scale-monitor-framebuffer)";

  config = lib.mkIf cfg.enable {
    dconf.settings."org/gnome/mutter".experimental-features = ["scale-monitor-framebuffer"];
  };
}
