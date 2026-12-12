{host, ...}: {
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
      user.extraGroups = ["wireshark" "plugdev" "libvirt" "seat" "users" "kvm"];
    };
    disko = {
      enable = true;
      device = "/dev/disk/by-id/nvme-eui.0025384551a270c3";
    };
    packages = {
      core.enable = true;
      fonts.enable = true;
      microvm.enable = true;
    };
    security.linux = {
      enable = true;
      doas = true;
      apparmor = true;
      firewall = true;
    };
    hardware = {
      audio.enable = true;
      bluetooth.enable = true;
      graphics.amd.enable = true;
    };
  };

  networking.hostName = host.name;

  system.stateVersion = host.stateVersion;
}
