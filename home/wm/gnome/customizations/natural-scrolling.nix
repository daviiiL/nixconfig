{
  config,
  lib,
  ...
}: let
  cfg = config.localHome.wm.gnome.customizations.natural-scrolling;
in {
  options.localHome.wm.gnome.customizations.natural-scrolling.enable =
    lib.mkEnableOption "natural scrolling for mouse and touchpad";

  config = lib.mkIf cfg.enable {
    dconf.settings = {
      "org/gnome/desktop/peripherals/mouse".natural-scroll = true;
      "org/gnome/desktop/peripherals/touchpad".natural-scroll = true;
    };
  };
}
