{
  localHome = {
    wm = {
      hyprland.enable = true;
      niri = {
        enable = true;
        live.enable = true;
      };
      gnome.enable = true;
      gnome.customizations = {
        close-keybind.enable = true;
        cursor-theme.enable = true;
        fractional-scaling.enable = true;
        terminal-keybind.enable = true;
      };
    };
    theme = {
      base.enable = true;
      matugen.enable = true;
    };
    programs = {
      shell = {
        zsh.enable = true;
        starship.enable = true;
      };
      cli = {
        nix-access-tokens.enable = true;
        coreutils.enable = true;
        claude-code.enable = true;
        fastfetch.enable = true;
      };
      development = {
        gnupg.enable = true;
        direnv.enable = true;
        android.enable = true;
        languages.php.enable = true;
      };
      editors = {
        nixvim.enable = true;
        vscode.enable = true;
      };
      documents.zathura.enable = true;
      terminals = {
        alacritty.enable = true;
        ghostty.enable = true;
      };
      browsers = {
        firefox.enable = true;
        chromium.enable = true;
      };
      communications.vesktop.enable = true;
    };
  };
}
