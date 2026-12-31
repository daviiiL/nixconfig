{
  config,
  lib,
  ...
}: let
  cfg = config.localHome.programs.browsers.google-chrome;
in {
  options.localHome.programs.browsers.google-chrome.enable =
    lib.mkEnableOption "google chrome browser";

  config = lib.mkIf cfg.enable {
    programs.google-chrome.enable = true;
  };
}
