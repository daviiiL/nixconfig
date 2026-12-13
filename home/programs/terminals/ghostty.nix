{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.programs.terminals.ghostty;
in {
  options.localHome.programs.terminals.ghostty.enable =
    lib.mkEnableOption "ghostty terminal";

  config = lib.mkIf cfg.enable {
    programs.ghostty = {
      enable = true;
      enableFishIntegration = true;
      enableZshIntegration = true;
      installVimSyntax = true;
      package = pkgs.ghostty;

      settings = {
        confirm-close-surface = false;
        window-padding-x = 10;
        keybind = [
          "super+t=new_split:auto"
          "super+w=close_surface"
        ];
      };
    };
  };
}
