{
  config,
  lib,
  ...
}: let
  cfg = config.localSystem.hardware.sensors;
in {
  options.localSystem.hardware.sensors = {
    enable = lib.mkEnableOption "iio-sensor-proxy (ambient light, accelerometer)";
  };

  config = lib.mkIf cfg.enable {
    hardware.sensor.iio.enable = true;
  };
}
