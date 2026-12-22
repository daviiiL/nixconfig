{
  config,
  lib,
  ...
}: let
  cfg = config.localHome.wm.niri.fcitx5;
in {
  options.localHome.wm.niri.fcitx5.enable =
    lib.mkEnableOption "fcitx5 input method for quickshell's language switcher";

  config = lib.mkIf cfg.enable {
    # fcitx5-with-addons already bundles the gtk, qt5/qt6 modules and configtool
    i18n.inputMethod = {
      enable = true;
      type = "fcitx5";
      fcitx5 = {
        waylandFrontend = true;
        # niri's autostart spawns it; a user unit would also run it under gnome and hyprland
        systemd.enable = false;
      };
    };
  };
}
