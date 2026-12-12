{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.theme.base.font;
  mono = "FiraCode Nerd Font";
in {
  options.localHome.theme.base.font.enable =
    lib.mkEnableOption "monospace font (FiraCode Nerd Font) for terminals; ui font left as gtk default";

  config = lib.mkIf cfg.enable {
    home.packages = [pkgs.nerd-fonts.fira-code];

    fonts.fontconfig = {
      enable = true;
      defaultFonts.monospace = [mono];
    };

    dconf.settings."org/gnome/desktop/interface".monospace-font-name = "${mono} 11";

    # ghostty package font override
    programs.ghostty.settings.font-family = lib.mkDefault mono;
  };
}
