{
  config,
  lib,
  ...
}: let
  cfg = config.localHome.wm.gnome.customizations.close-keybind;
in {
  options.localHome.wm.gnome.customizations.close-keybind.enable =
    lib.mkEnableOption "super+q closes the focused window";

  config = lib.mkIf cfg.enable {
    dconf.settings."org/gnome/desktop/wm/keybindings".close = ["<Super>q"];
  };
}
