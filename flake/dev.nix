{inputs, ...}: {
  perSystem = {
    pkgs,
    system,
    ...
  }: {
    formatter = pkgs.alejandra;

    devShells.default = pkgs.mkShell {
      packages = with pkgs; [
        alejandra
        nixd
        nil
        jq
        fzf
        inputs.home-manager.packages.${system}.default
      ];
    };
  };
}
