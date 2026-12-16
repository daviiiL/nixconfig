# nixos-generate-config only adds kvm-<cpu> when vmx/svm is visible, so a
# hardware-configuration.nix generated with virtualization off in the bios
# leaves it out. the module still won't load until the bios enables vmx/svm
{
  config,
  lib,
  ...
}: let
  cfg = config.localSystem.hardware.kvm;
in {
  options.localSystem.hardware.kvm = {
    enable = lib.mkEnableOption "kvm kernel module loaded at boot";
    cpu = lib.mkOption {
      type = lib.types.enum ["intel" "amd"];
      description = "cpu vendor, picks kvm-intel or kvm-amd.";
    };
  };

  config = lib.mkIf cfg.enable {
    boot.kernelModules = ["kvm-${cfg.cpu}"];
  };
}
