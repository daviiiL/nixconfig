{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.wm.gnome;
in {
  imports = [
    ./extensions.nix
    ./customizations
  ];

  options.localHome.wm.gnome.enable =
    lib.mkEnableOption "GNOME desktop userland (control center, tweaks, dconf-editor, extensions)";

  config = lib.mkIf cfg.enable {
    localHome.wm.gnome.extensions.enable = lib.mkDefault true;

    home.packages = with pkgs; [
      gnome-control-center
      # tweaks & inspectors
      gnome-tweaks
      gnome-browser-connector
      dconf-editor
    ];
  };
}
