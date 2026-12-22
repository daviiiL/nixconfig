{
  localSystem.core.lix.enable = true;

  localSystem.darwin = {
    settings.enable = true;
    defaults.enable = true;
    security.enable = true;
    packages.enable = true;
    homebrew = {
      enable = true;
      brews = [
        "teamookla/speedtest/speedtest"
      ];
      casks = [
        "j178/tap/leetgo"
      ];
    };
  };
}
