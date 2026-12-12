{
  config,
  lib,
  ...
}: let
  cfg = config.localHome.theme.ghostty-mocha;
in {
  options.localHome.theme.ghostty-mocha.enable =
    lib.mkEnableOption "ghostty catppuccin-mocha (dark) theme";

  config = lib.mkIf cfg.enable {
    programs.ghostty.settings = {
      theme = "Catppuccin Mocha";
      background = "000000";
    };
  };
}
