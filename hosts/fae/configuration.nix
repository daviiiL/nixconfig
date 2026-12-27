{
  localSystem = {
    cachix.enable = true;
    core = {
      boot.enable = true;
      boot.secureBoot = true;
      locale.enable = true;
      network.enable = true;
      settings.enable = true;
      shell.enable = true;
      user.enable = true;
    };
    disko = {
      enable = true;
      device = "/dev/disk/by-id/nvme-eui.002538f951caa643";
    };
    packages = {
      core.enable = true;
      fonts.enable = true;
      microvm.enable = true;
      niri.enable = true;
    };
    security.linux = {
      enable = true;
      doas = true;
      apparmor = true;
      firewall = true;
    };
    security.dmaProtection.enable = false;
    hardware = {
      laptop.enable = true;
      audio.enable = true;
      power.enable = true;
      bluetooth.enable = true;
      sensors.enable = true;
      intel-arc = {
        enable = true;
        compute.enable = true;
        enableGuc = false;
      };
    };
    services = {
      cloudflare-warp.enable = true;
      fwupd.enable = true;
      gnome.full.enable = true;
      printing.enable = true;
    };
  };
}
