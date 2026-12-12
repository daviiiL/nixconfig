{
  host,
  inputs,
  config,
  ...
}: let
  unstable = import inputs.nixpkgs-unstable.outPath {
    system = host.system;
    config.allowUnfree = true;
  };

  # 25.11's 580.142 driver doesn't build against the 7.1 kernel, and the
  # 620.x branch has the Blackwell display/DSC fixes for the 5K monitor.
  nvidiaDriver =
    (unstable.linuxPackagesFor config.boot.kernelPackages.kernel).nvidiaPackages.latest;
in {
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
      nvidia = {
        enable = true;
        driverPackage = nvidiaDriver;
      };
    };
    services = {
      gnome.full.enable = true;
    };
  };

  networking.hostName = host.name;

  system.stateVersion = host.stateVersion;
}
