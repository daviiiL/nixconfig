{
  config,
  lib,
  ...
}: let
  cfg = config.localSystem.hardware.caffeinated;
in {
  options.localSystem.hardware.caffeinated.enable =
    lib.mkEnableOption "never sleep: suspend and hibernate disabled in systemd";

  config = lib.mkIf cfg.enable {
    # desktop: the display fails to relink after resume, and sleep saves little.
    # applies to every session, not only gnome
    systemd.sleep.settings.Sleep = {
      AllowSuspend = "no";
      AllowHibernation = "no";
      AllowHybridSleep = "no";
      AllowSuspendThenHibernate = "no";
    };

    # usb autosuspend off: the kernel default covers devices found at boot,
    # the udev rule covers hotplugged ones and drivers that re-enable it
    boot.kernelParams = ["usbcore.autosuspend=-1"];
    services.udev.extraRules = ''
      ACTION=="add", SUBSYSTEM=="usb", TEST=="power/control", ATTR{power/control}="on"
    '';
  };
}
