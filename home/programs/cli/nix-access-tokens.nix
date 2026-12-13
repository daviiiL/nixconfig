{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.programs.cli.nix-access-tokens;
in {
  options.localHome.programs.cli.nix-access-tokens = {
    enable = lib.mkEnableOption "user nix.conf that includes access tokens from a secrets file";

    file = lib.mkOption {
      type = lib.types.str;
      default = "${config.home.homeDirectory}/.secrets/nix-access-tokens.conf";
      description = "File holding `access-tokens = github.com=...`, kept out of the store.";
    };
  };

  config = lib.mkIf cfg.enable {
    nix.package = lib.mkDefault pkgs.nix;
    nix.extraOptions = ''
      !include ${cfg.file}
    '';
  };
}
