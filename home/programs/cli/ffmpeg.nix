{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.programs.cli.ffmpeg;
in {
  options.localHome.programs.cli.ffmpeg.enable =
    lib.mkEnableOption "ffmpeg audio/video converter";

  config = lib.mkIf cfg.enable {
    home.packages = [pkgs.ffmpeg];
  };
}
