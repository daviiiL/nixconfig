{
  config,
  lib,
  ...
}: let
  cfg = config.localHome.wm.gnome.customizations.terminal-keybind;
  path = "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/";
in {
  options.localHome.wm.gnome.customizations.terminal-keybind.enable =
    lib.mkEnableOption "super+return launches ghostty";

  config = lib.mkIf cfg.enable {
    dconf.settings = {
      "org/gnome/settings-daemon/plugins/media-keys".custom-keybindings = [path];
      "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
        binding = "<Super>Return";
        command = "ghostty";
        name = "Launch Terminal";
      };
    };
  };
}
