{
  config,
  lib,
  ...
}: let
  cfg = config.localHome.theme.ghostty-latte;
in {
  options.localHome.theme.ghostty-latte.enable =
    lib.mkEnableOption "ghostty catppuccin-latte (white background) theme";

  config = lib.mkIf cfg.enable {
    programs.ghostty.settings = {
      theme = "Catppuccin Latte";
      background = "ffffff";
    };
  };
}
