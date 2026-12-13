{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.wm.gnome.customizations.wake-display;

  # works over ssh: the session bus address is not inherited there
  wakedisplay = pkgs.writeShellScriptBin "wakedisplay" ''
    export DBUS_SESSION_BUS_ADDRESS="''${DBUS_SESSION_BUS_ADDRESS:-unix:path=/run/user/$(id -u)/bus}"
    exec ${pkgs.systemd}/bin/busctl --user set-property \
      org.gnome.Mutter.DisplayConfig /org/gnome/Mutter/DisplayConfig \
      org.gnome.Mutter.DisplayConfig PowerSaveMode i 0
  '';
in {
  options.localHome.wm.gnome.customizations.wake-display.enable =
    lib.mkEnableOption "wakedisplay command (sets mutter PowerSaveMode to on)";

  config = lib.mkIf cfg.enable {
    home.packages = [wakedisplay];
  };
}
