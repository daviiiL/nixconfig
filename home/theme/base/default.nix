{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.theme.base;
in {
  imports = [
    ./font.nix
  ];

  options.localHome.theme.base.enable =
    lib.mkEnableOption "shared theme base (adw-gtk3, Papirus icons, font)";

  config = lib.mkIf cfg.enable {
    localHome.theme.base.font.enable = lib.mkDefault true;

    gtk = {
      enable = true;
      theme = {
        name = "adw-gtk3-dark";
        package = pkgs.adw-gtk3;
      };
      iconTheme = {
        name = "Papirus-Dark";
        package = pkgs.papirus-icon-theme;
      };
      # something writes this into gtk-3.0/settings.ini at runtime; declaring it
      # keeps the file identical so switches don't hit a clobber error.
      gtk3.extraConfig.gtk-application-prefer-dark-theme = 1;
    };
  };
}
