{
  localHome = {
    platform.darwin.applications.enable = true;
    programs = {
      shell = {
        zsh.enable = true;
        starship.enable = true;
      };
      cli = {
        nix-access-tokens.enable = true;
        coreutils.enable = true;
        opencode.enable = true;
        networking.enable = true;
        ripgrep.enable = true;
      };
      development = {
        direnv.enable = true;
        devenv.enable = true;
        git.enable = true;
        aws.enable = true;
        languages = {
          node.enable = true;
          dart.enable = true;
          go.enable = true;
          php.enable = true;
          python.enable = true;
          latex.enable = true;
          nix.enable = true;
        };
        databases = {
          mysql.enable = true;
          postgresql.enable = true;
        };
      };
      editors = {
        tree-sitter.enable = true;
        nixvim.enable = true;
      };
      terminals = {
        tmux.enable = true;
        zellij.enable = true;
      };
    };
  };
}
