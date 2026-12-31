{
  host,
  inputs,
  config,
  ...
}: let
  unstable = import inputs.nixpkgs-unstable.outPath {
    inherit (host) system;
    config.allowUnfree = true;
  };

  # unstable's driver runs ahead of the stable channel's (620.85 vs 620.73 on
  # 26.11), and the 620.x branch has the Blackwell display/DSC fixes for the
  # 5K monitor. built against the config's kernel, so it tracks linuxPackages_latest.
  nvidiaDriver =
    (unstable.linuxPackagesFor config.boot.kernelPackages.kernel).nvidiaPackages.latest;
in {
  localSystem = {
    cachix.enable = true;
    core = {
      boot.enable = true;
      boot.secureBoot = true;
      lix.enable = true;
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
      docker = {
        enable = true;
        rootless = true;
      };
      niri.enable = true;
    };
    security.linux = {
      enable = true;
      doas = true;
      apparmor = true;
      firewall = true;
    };
    security.dmaProtection.enable = true;
    hardware = {
      audio.enable = true;
      bluetooth.enable = true;
      nvidia = {
        enable = true;
        driverPackage = nvidiaDriver;
      };
      caffeinated.enable = true;
      peripherals.nuphy.enable = true;
      kvm = {
        enable = true;
        cpu = "intel";
      };
    };
    services = {
      cloudflare-warp.enable = true;
      gnome.full.enable = true;
      gpm.enable = true;
      input-methods = {
        enable = true;
        chinese = true;
      };
    };
  };
}
