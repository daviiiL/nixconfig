# unstable/pinned stuff so modules can just say pkgs.<name>
{inputs}: final: prev: let
  unstable = import inputs.nixpkgs-unstable {
    inherit (final.stdenv.hostPlatform) system;
    config.allowUnfree = true;
  };
in {
  inherit (unstable) claude-code devenv vscode gh;
  inherit (unstable) btop fzf zathura fuzzel anyrun hyprlock;
  inherit (unstable) awww;

  # opencode: unstable lags upstream releases; bump version + src hash, then
  # build once with lib.fakeHash for bunDeps to get its new hash.
  opencode = unstable.opencode.overrideAttrs (finalAttrs: old: {
    version = "2.6.6";
    src = final.fetchFromGitHub {
      owner = "anomalyco";
      repo = "opencode";
      tag = "v${finalAttrs.version}";
      hash = "sha256-auOGbFQFl1APLnj6zF1GBdrsuwi7ee1/k46HgS/+O/4=";
    };
    bunDeps = old.bunDeps.overrideAttrs {
      inherit (finalAttrs) version src;
      outputHash = "sha256-7kLQ0Jzj/itC3SIMnw899GAYEfnXFN37RNgq3cadj7g=";
    };
    # 2.6 embeds a rune web bundle built with pwsh; skip it (tui only, no `opencode web` ui)
    buildPhase =
      builtins.replaceStrings ["--skip-ripgrep"] ["--skip-ripgrep --skip-web-ui"] old.buildPhase;
  });

  gnomeExtensions =
    prev.gnomeExtensions
    // {
      inherit (unstable.gnomeExtensions) appindicator dash-to-dock search-light;
    };

  tectonic-unwrapped = prev.tectonic-unwrapped.overrideAttrs (old: {
    buildInputs =
      (old.buildInputs or [])
      ++ final.lib.optionals
      (final.lib.versionAtLeast old.version "0.17.0" && !(builtins.elem final.aws-lc (old.buildInputs or [])))
      [final.aws-lc];
  });

  # ngrok: nixpkgs lags upstream; bump by querying https://update.ngrok-agent.com/check
  # (see nixpkgs pkgs/by-name/ng/ngrok/update.sh) and converting checksums with
  # `nix hash convert --hash-algo sha256 --to sri <hex>`.
  ngrok = let
    version = "3.39.14";
    sources = {
      x86_64-linux = final.fetchurl {
        url = "https://bin.ngrok.com/a/4soJEDnXcBE/ngrok-v3-${version}-linux-amd64";
        hash = "sha256-2OAj1E5Ft1VkQkNxKnKV0/yL71OuZFgZm2Qx+9TDQKY=";
      };
      aarch64-linux = final.fetchurl {
        url = "https://bin.ngrok.com/a/inZkxJnFBvM/ngrok-v3-${version}-linux-arm64";
        hash = "sha256-Dur2278Kl86J9zokLoCDHB6VDT7fyQcON6rewoWV9+U=";
      };
      x86_64-darwin = final.fetchurl {
        url = "https://bin.ngrok.com/a/7CY6XYYnuVe/ngrok-v3-${version}-darwin-amd64";
        hash = "sha256-33OMG4y8zGlZI84bqKqpYJGx2v136GdMTInZsbPR8Oc=";
      };
      aarch64-darwin = final.fetchurl {
        url = "https://bin.ngrok.com/a/nhDurA71FV2/ngrok-v3-${version}-darwin-arm64";
        hash = "sha256-0A64ZHcKd+4LWfarsTZTCCYPVgDeoJgvvj/CpRpOfeE=";
      };
    };
  in
    prev.ngrok.overrideAttrs (old: {
      inherit version;
      src = sources.${final.stdenv.hostPlatform.system} or old.src;
      passthru = (old.passthru or {}) // {inherit sources;};
    });

  dart =
    if final.stdenv.hostPlatform.system == "aarch64-darwin"
    then
      prev.dart.overrideAttrs (finalAttrs: _prev: {
        version = "3.13.3";
        src = final.fetchurl {
          url = "https://storage.googleapis.com/dart-archive/channels/stable/release/${finalAttrs.version}/sdk/dartsdk-macos-arm64-release.zip";
          hash = "sha256-xwO8uyXKDMXfkQn7gnLVJ4asFHgkN72eNloBmFJzwcw=";
        };
      })
    else prev.dart;
}
