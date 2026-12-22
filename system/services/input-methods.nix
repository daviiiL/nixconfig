{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localSystem.services.input-methods;
  ims =
    ["keyboard-us"]
    ++ lib.optional cfg.chinese "pinyin"
    ++ lib.optional cfg.japanese "mozc";
in {
  options.localSystem.services.input-methods = {
    enable = lib.mkEnableOption "fcitx5 input method (Wayland frontend)";
    chinese = lib.mkEnableOption "Chinese pinyin (fcitx5-chinese-addons)";
    japanese = lib.mkEnableOption "Japanese addons (mozc)";
  };

  config = lib.mkIf cfg.enable {
    i18n.inputMethod = {
      enable = true;
      type = "fcitx5";
      fcitx5 = {
        waylandFrontend = true;
        addons = with pkgs;
          [fcitx5-gtk]
          ++ lib.optionals cfg.chinese [qt6Packages.fcitx5-chinese-addons]
          ++ lib.optionals cfg.japanese [fcitx5-mozc];
        # /etc/xdg/fcitx5/profile; a ~/.config/fcitx5/profile written by fcitx5 takes precedence
        settings.inputMethod =
          {
            GroupOrder."0" = "Default";
            "Groups/0" = {
              Name = "Default";
              "Default Layout" = "us";
              DefaultIM = lib.last ims;
            };
          }
          // lib.listToAttrs (lib.imap0 (i: im: lib.nameValuePair "Groups/0/Items/${toString i}" {Name = im;}) ims);
      };
    };
  };
}
