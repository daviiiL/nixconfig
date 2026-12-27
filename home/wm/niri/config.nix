{
  config,
  lib,
  ...
}: let
  cfg = config.localHome.wm.niri;
  checkout = "${config.localHome.programs.shell.zsh.flakePath}/home/wm/niri/config";
  source = path:
    if cfg.live.enable
    then config.lib.file.mkOutOfStoreSymlink "${checkout}/${path}"
    else ./config + "/${path}";
  variant =
    if cfg.ultrawideSupport
    then "ultrawide-screen"
    else "standard-screen";
in {
  options.localHome.wm.niri = {
    ultrawideSupport = lib.mkEnableOption "quarter-width columns and preset width keybinds for ultrawide monitors";
    live.enable = lib.mkEnableOption "linking niri config to the nixconfig checkout so edits apply without a switch";
  };

  config = lib.mkIf cfg.enable {
    xdg.configFile = {
      "niri/config.kdl".source = source "config.kdl";
      "niri/configs".source = source "configs";
      "niri/variant.kdl".source = source "variants/${variant}.kdl";
    };
  };
}
