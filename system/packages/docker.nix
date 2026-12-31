{
  config,
  host,
  inputs,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localSystem.packages.docker;
in {
  options.localSystem.packages.docker = {
    enable = lib.mkEnableOption "Docker daemon and compose2nix";
    rootless = lib.mkEnableOption "rootless Docker instead of the root daemon";
  };

  config = lib.mkIf cfg.enable {
    virtualisation.docker = {
      enable = !cfg.rootless;
      package = pkgs.docker_29;
      rootless = lib.mkIf cfg.rootless {
        enable = true;
        package = pkgs.docker_29;
        setSocketVariable = true;
        daemon.settings.dns = ["10.0.2.3"];
      };
    };

    environment.systemPackages = [
      inputs.compose2nix.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    users.users.${host.user}.extraGroups = lib.optional (!cfg.rootless) "docker";
  };
}
