# `nix flake check` builds every host for the current system, plus a format check.
# `nix flake check --no-build` for eval only
{self, ...}: {
  perSystem = {
    lib,
    pkgs,
    system,
    ...
  }: let
    onSystem = lib.filterAttrs (_: c: c.pkgs.stdenv.hostPlatform.system == system);
    checksFor = prefix: out: cfgs:
      lib.mapAttrs' (name: c: lib.nameValuePair "${prefix}-${name}" (out c)) (onSystem cfgs);
  in {
    checks =
      checksFor "nixos" (c: c.config.system.build.toplevel) self.nixosConfigurations
      // checksFor "darwin" (c: c.system) self.darwinConfigurations
      // checksFor "home" (c: c.activationPackage) self.homeConfigurations
      // {
        formatting = pkgs.runCommand "alejandra-check" {nativeBuildInputs = [pkgs.alejandra];} ''
          alejandra --check ${self} && touch $out
        '';
      };
  };
}
