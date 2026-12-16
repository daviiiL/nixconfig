{
  config,
  lib,
  ...
}: let
  cfg = config.localSystem.darwin.settings;
in {
  options.localSystem.darwin.settings = {
    enable = lib.mkEnableOption "nix daemon settings (gc, optimisation, flakes)";
    gcRetention = lib.mkOption {
      type = lib.types.str;
      default = "5d";
      description = "Garbage collection retention period (e.g. \"5d\", \"30d\").";
    };
  };

  config = lib.mkIf cfg.enable {
    # home-manager owns interactive zsh. programs.zsh.enable stays on:
    # /etc/zshenv is what loads the nix-darwin environment
    programs.zsh = {
      # hm runs compinit. a second one here never agrees with it on the
      # fpath file count, so ~/.zcompdump got rebuilt twice per shell
      enableGlobalCompInit = false;
      # nvm and sdkman call bashcompinit themselves
      enableBashCompletion = false;
      # starship sets the prompt
      promptInit = "";
    };

    nix = {
      optimise.automatic = true;
      settings.experimental-features = ["nix-command" "flakes"];

      gc = {
        automatic = true;
        options = "--delete-older-than ${cfg.gcRetention}";
      };
    };
  };
}
