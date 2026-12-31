{
  localHome = {
    wm = {
      hyprland.enable = true;
      niri = {
        enable = true;
        ultrawideSupport = true;
        live.enable = true;
      };
      gnome.enable = true;
      gnome.customizations = {
        close-keybind.enable = true;
        cursor-theme.enable = true;
        fractional-scaling.enable = true;
        natural-scrolling.enable = true;
        no-auto-suspend.enable = true;
        terminal-keybind.enable = true;
        defaultWallpaper.enable = true;
        wake-display.enable = true;
      };
    };
    theme = {
      base.enable = true;
      matugen.enable = true;
      ghostty-mocha.enable = true;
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
        opencode.enable = true;
        fastfetch.enable = true;
        ffmpeg.enable = true;
        ripgrep.enable = true;
        jq.enable = true;
        gptfdisk.enable = true;
        traceroute.enable = true;
      };
      development = {
        git.enable = true;
        gnupg.enable = true;
        direnv.enable = true;
        languages = {
          php.enable = true;
          python.enable = true;
        };
      };
      editors = {
        nixvim.enable = true;
        vscode.enable = true;
      };
      documents.zathura.enable = true;
      engineering = {
        bambu-studio.enable = true;
        blender.enable = true;
      };
      utilities = {
        unraid-usb-creator.enable = true;
        ventoy.enable = true;
      };
      terminals = {
        alacritty.enable = true;
        ghostty.enable = true;
      };
      browsers = {
        firefox.enable = true;
        chromium.enable = true;
        google-chrome.enable = true;
      };
      communications.vesktop.enable = true;
    };
  };
}
