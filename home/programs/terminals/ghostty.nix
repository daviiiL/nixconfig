{
  config,
  lib,
  ...
}: let
  cfg = config.localHome.programs.terminals.ghostty;
in {
  options.localHome.programs.terminals.ghostty.enable =
    lib.mkEnableOption "ghostty terminal";

  config = lib.mkIf cfg.enable {
    programs.ghostty = {
      enable = true;
      enableZshIntegration = true;
      installVimSyntax = true;

      settings = {
        confirm-close-surface = false;
        window-padding-x = 10;
        shell-integration-features = "ssh-env,ssh-terminfo";
        keybind = [
          "super+t=new_split:auto"
          "super+w=close_surface"
        ];
      };
    };
  };
}
