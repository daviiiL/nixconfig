{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.programs.utilities.ventoy;
in {
  options.localHome.programs.utilities.ventoy.enable =
    lib.mkEnableOption "ventoy multi-iso usb creator (gui build, permits its insecure flag)";

  config = lib.mkIf cfg.enable {
    # nixpkgs marks ventoy insecure for its unauditable binary blobs (nixpkgs#404663).
    # predicate on name instead of permittedInsecurePackages so version bumps don't break eval.
    nixpkgs.config.allowInsecurePredicate = pkg: lib.getName pkg == "ventoy";
    home.packages = [pkgs.ventoy-full];
  };
}
