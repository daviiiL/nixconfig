{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localSystem.core.lix;
in {
  options.localSystem.core.lix.enable =
    lib.mkEnableOption "lix as the system nix (nix.package = lixPackageSets.stable.lix)";

  # no overlay rewiring nixpkgs-review, colmena etc.: none of them are used here,
  # so they keep cppnix
  config = lib.mkIf cfg.enable {
    nix.package = pkgs.lixPackageSets.stable.lix;
  };
}
