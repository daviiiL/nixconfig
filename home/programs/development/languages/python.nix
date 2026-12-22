{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.localHome.programs.development.languages.python;
in {
  options.localHome.programs.development.languages.python = {
    enable = lib.mkEnableOption "Python 3 with data science libraries, pyright, ruff and uv";

    # lets other modules add to the one env instead of installing a second python3
    extraPackages = lib.mkOption {
      type = lib.types.listOf (lib.types.functionTo (lib.types.listOf lib.types.package));
      default = [];
      example = lib.literalExpression "[(ps: [ps.dbus-python])]";
      description = "extra python modules for the shared python3 env";
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      (python3.withPackages (ps:
        with ps;
          [
            numpy
            pandas
            polars
            pyarrow
            openpyxl
            scipy
            scikit-learn
            statsmodels
            matplotlib
            seaborn
            plotly
            jupyterlab
            ipykernel
            ipython
            tqdm
            requests
          ]
          ++ lib.concatMap (f: f ps) cfg.extraPackages))
      pyright
      ruff
      uv
    ];
  };
}
