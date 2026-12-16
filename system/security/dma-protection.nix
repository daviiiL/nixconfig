# kernel half of dma protection. the firmware half (vt-d plus pre-boot dma
# protection, which sets the dmar opt-in flag) is a bios setting; without a
# dmar table these params do nothing
{
  config,
  lib,
  ...
}: let
  cfg = config.localSystem.security.dmaProtection;
in {
  options.localSystem.security.dmaProtection.enable =
    lib.mkEnableOption "iommu forced on and strict, early efi pci dma disabled";

  config = lib.mkIf cfg.enable {
    boot.kernelParams = [
      # nixpkgs kernels ship with CONFIG_INTEL_IOMMU_DEFAULT_ON unset
      "intel_iommu=on"
      "amd_iommu=force_isolation"
      "iommu=force"
      "iommu.passthrough=0"
      # unmaps are flushed immediately instead of batched (lazy is the default)
      "iommu.strict=1"
      # clears bus mastering in the efi stub, covering the gap before the
      # iommu is up
      "efi=disable_early_pci_dma"
    ];
  };
}
