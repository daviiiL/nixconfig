{
  config,
  lib,
  ...
}: let
  cfg = config.localHome.wm.gnome.customizations.defaultWallpaper;
  uri = "file://${../../../../assets/nixos-frost-wallpaper_8k-ulrawide.png}";
in {
  options.localHome.wm.gnome.customizations.defaultWallpaper.enable =
    lib.mkEnableOption "nixos frost wallpaper for desktop and lock screen";

  config = lib.mkIf cfg.enable {
    dconf.settings = {
      "org/gnome/desktop/background" = {
        picture-uri = uri;
        picture-uri-dark = uri;
        picture-options = "zoom";
      };
      "org/gnome/desktop/screensaver" = {
        picture-uri = uri;
        picture-options = "zoom";
      };
    };
  };
}
