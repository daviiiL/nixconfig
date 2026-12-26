{
  config,
  lib,
  ...
}: let
  cfg = config.localSystem.services.cloudflare-warp;
in {
  options.localSystem.services.cloudflare-warp.enable = lib.mkEnableOption "cloudflare warp client and daemon";

  config = lib.mkIf cfg.enable {
    services.cloudflare-warp = {
      enable = true;
      openFirewall = false;
    };
  };
}
