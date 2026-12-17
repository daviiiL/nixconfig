# run by `nix run .#install`. invokes the live iso flake installation process per host.
{
  perSystem = {
    lib,
    pkgs,
    ...
  }: {
    packages = lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
      install = pkgs.writeShellApplication {
        name = "install";
        runtimeInputs = with pkgs; [
          fzf
          git
          jq
          curl
          nixos-install-tools
          mkpasswd
        ];
        text = ''
          root=$(git rev-parse --show-toplevel 2>/dev/null || true)
          if [[ -z $root || ! -f $root/sh-scripts/install.sh ]]; then
            echo "run this from inside a nixconfig checkout" >&2
            exit 1
          fi
          exec bash "$root/sh-scripts/install.sh" "$@"
        '';
      };
    };
  };
}
