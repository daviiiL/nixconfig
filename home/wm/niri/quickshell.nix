{
  config,
  lib,
  inputs,
  pkgs,
  ...
}: let
  cfg = config.localHome.wm.niri;
  python = config.localHome.programs.development.languages.python;
  # scripts/fcitx-watch.py
  pythonDeps = ps: [ps.dbus-python ps.pygobject3];
  system = pkgs.stdenv.hostPlatform.system;
  qtPkgs = inputs.qml-niri.inputs.nixpkgs.legacyPackages.${system};
  # qml-niri's build ships the niri qml plugin
  quickshellPkg = inputs.qml-niri.packages.${system}.quickshell.overrideAttrs (prev: {
    buildInputs =
      prev.buildInputs
      ++ (with qtPkgs.kdePackages; [
        syntax-highlighting
        qt5compat
        qtimageformats
      ]);
    qtWrapperArgs =
      (prev.qtWrapperArgs or [])
      ++ [
        "--unset"
        "QML_IMPORT_PATH"
        "--unset"
        "QML2_IMPORT_PATH"
      ];
  });
in {
  config = lib.mkIf cfg.enable {
    localHome.programs.terminals.ghostty.enable = lib.mkDefault true;

    # hard dep: fcitx-watch.py needs dbus + gi. plain `true` (not mkDefault) so a
    # host setting it false is an eval conflict instead of silently losing the bridge
    localHome.programs.development.languages.python = {
      enable = true;
      extraPackages = [pythonDeps];
    };

    assertions = [
      {
        assertion = python.enable;
        message = "localHome.wm.niri (quickshell) requires localHome.programs.development.languages.python.enable = true (scripts/fcitx-watch.py needs dbus-python + pygobject3).";
      }
    ];

    # hm only exposes profile fonts to fontconfig when this is on
    fonts.fontconfig.enable = true;

    home.sessionVariables.TERMINAL = "ghostty";

    home.packages = with pkgs; [
      quickshellPkg
      kdePackages.qtbase
      kdePackages.qt5compat
      kdePackages.qtdeclarative
      kdePackages.qtsvg
      kdePackages.qtimageformats
      material-symbols
      xdg-desktop-portal
      jetbrains-mono
      # magick, for thumbnails
      imagemagick
      # secret-tool
      libsecret
    ];
  };
}
