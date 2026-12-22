# expose nuphy keyboard hidraw nodes to webhid apps
{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localSystem.hardware.peripherals.nuphy;
in {
  options.localSystem.hardware.peripherals.nuphy.enable =
    lib.mkEnableOption "webhid access (uaccess on hidraw) to nuphy keyboards for via and nuphyio";

  config = lib.mkIf cfg.enable {
    # uaccess must be tagged before 73-seat-late.rules applies the acl;
    # services.udev.extraRules lands in 99-local.rules, which is too late
    services.udev.packages = [
      (pkgs.writeTextFile {
        name = "nuphy-webhid-udev-rules";
        destination = "/etc/udev/rules.d/70-nuphy-webhid.rules";
        text = ''
          KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="19f5", TAG+="uaccess"
        '';
      })
    ];
  };
}
