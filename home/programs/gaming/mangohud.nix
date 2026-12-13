{
  config,
  lib,
  ...
}: let
  cfg = config.localHome.programs.gaming.mangohud;
in {
  options.localHome.programs.gaming.mangohud.enable =
    lib.mkEnableOption "mangohud overlay with a default layout (per game, not session-wide)";

  config = lib.mkIf cfg.enable {
    programs.mangohud = {
      enable = true;
      enableSessionWide = false;
      settings = {
        fps = true;
        frametime = true;
        frame_timing = true;
        cpu_stats = true;
        cpu_temp = true;
        gpu_stats = true;
        gpu_temp = true;
        ram = true;
        vram = true;
        toggle_hud = "Shift_R+F12";
      };
    };
  };
}
