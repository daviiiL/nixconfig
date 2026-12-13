{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.wm.gnome.customizations.cursor-theme;
in {
  options.localHome.wm.gnome.customizations.cursor-theme.enable =
    lib.mkEnableOption "bibata-modern-classic cursor (gtk, x11)";

  # gtk.enable comes from theme.base; without it the gtk cursor never reaches dconf
  config = lib.mkIf cfg.enable {
    home.pointerCursor = {
      enable = true;
      gtk.enable = true;
      x11.enable = true;
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
      size = 24;
    };
  };
}
