# unstable/pinned stuff so modules can just say pkgs.<name>
{inputs}: final: prev: let
  unstable = import inputs.nixpkgs-unstable {
    inherit (final.stdenv.hostPlatform) system;
    config.allowUnfree = true;
  };
in {
  inherit (unstable) devenv vscode gh;
  inherit (unstable) btop fzf zathura hyprlock;
  inherit (unstable) awww;

  # bump: version from https://downloads.claude.ai/claude-code-releases/latest,
  # hashes are the per-platform checksums in <version>/manifest.zst.json
  # (`nix hash to-sri sha256:<hex>`).
  claude-code = let
    version = "2.1.358";
    platforms = {
      x86_64-linux = {
        key = "linux-x64";
        hash = "sha256-tse7LR9OAnkI0m2ZVIY2jE4os5Sp8lNNPa37wWYLNhI=";
      };
      aarch64-darwin = {
        key = "darwin-arm64";
        hash = "sha256-ENcB1xyPGQWudOWc5h9yaiouco9HWcDT2OcA4V6m2Bc=";
      };
    };
    platform = platforms.${final.stdenv.hostPlatform.system};
    inherit (final) lib stdenvNoCC;
  in
    stdenvNoCC.mkDerivation {
      pname = "claude-code";
      inherit version;
      src = final.fetchurl {
        url = "https://downloads.claude.ai/claude-code-releases/${version}/${platform.key}/claude.zst";
        inherit (platform) hash;
      };
      dontUnpack = true;
      dontBuild = true;
      # stripping drops the appended bun payload, leaving a bare bun runtime
      dontStrip = true;
      nativeBuildInputs =
        [final.makeShellWrapper final.zstd]
        ++ lib.optionals stdenvNoCC.hostPlatform.isElf [final.autoPatchelfHook];
      installPhase = ''
        runHook preInstall
        mkdir -p $out/bin
        unzstd -q $src -o $out/bin/claude
        chmod 755 $out/bin/claude
        wrapProgram $out/bin/claude \
          --set DISABLE_AUTOUPDATER 1 \
          --set DISABLE_INSTALLATION_CHECKS 1 \
          --set USE_BUILTIN_RIPGREP 0 \
          --set-default CLAUDE_CODE_CERT_STORE system \
          ${lib.optionalString stdenvNoCC.hostPlatform.isLinux "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [final.alsa-lib]}"} \
          --prefix PATH : ${lib.makeBinPath ([final.procps final.ripgrep] ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [final.bubblewrap final.socat])}
        runHook postInstall
      '';
      meta = {
        description = "agentic coding tool for the terminal";
        homepage = "https://github.com/anthropics/claude-code";
        license = lib.licenses.unfree;
        sourceProvenance = [lib.sourceTypes.binaryNativeCode];
        platforms = builtins.attrNames platforms;
        mainProgram = "claude";
      };
    };

  # bump from https://github.com/anomalyco/opencode/releases (asset digest is
  # hex sha256, convert with `nix hash to-sri sha256:<hex>`).
  opencode = let
    version = "2.6.7";
    platforms = {
      x86_64-linux = {
        asset = "opencode-linux-x64.tar.gz";
        hash = "sha256-Uoyo8x4SYKwS46GJgidjf+xSVP0ChvC1bb50C4uochc=";
      };
      aarch64-darwin = {
        asset = "opencode-darwin-arm64.zip";
        hash = "sha256-2eM9yGEXhPmL/fKQpD+jzQjGw9qB4kG+pYP+CccozlE=";
      };
    };
    platform = platforms.${final.stdenv.hostPlatform.system};
    inherit (final) lib stdenvNoCC;
    inherit (stdenvNoCC.hostPlatform) isLinux isDarwin isElf;
  in
    stdenvNoCC.mkDerivation {
      pname = "opencode";
      inherit version;
      src = final.fetchurl {
        url = "https://github.com/anomalyco/opencode/releases/download/v${version}/${platform.asset}";
        inherit (platform) hash;
      };
      sourceRoot = ".";
      dontBuild = true;
      # stripping drops the appended bun payload, leaving a bare bun runtime
      dontStrip = true;
      nativeBuildInputs =
        [final.makeShellWrapper final.installShellFiles]
        ++ lib.optionals isDarwin [final.unzip]
        ++ lib.optionals isElf [final.autoPatchelfHook];
      buildInputs = lib.optionals isLinux [final.stdenv.cc.cc.lib];
      installPhase = ''
        runHook preInstall
        install -Dm755 opencode $out/bin/opencode
        # patch now, the hook only runs in fixup and completions need a runnable binary
        ${lib.optionalString isElf "autoPatchelf $out/bin"}
        wrapProgram $out/bin/opencode \
          --set OPENCODE_DISABLE_AUTOUPDATE true \
          --suffix PATH : ${lib.makeBinPath ([final.ripgrep] ++ lib.optionals isDarwin [final.sysctl])} \
          ${lib.optionalString isLinux "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath (with final; [stdenv.cc.cc wayland alsa-lib libpulseaudio libxcb])}"}
        runHook postInstall
      '';
      postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
        export HOME=$(mktemp -d) TMPDIR=$(mktemp -d)
        installShellCompletion --cmd opencode \
          --bash <($out/bin/opencode --completions bash) \
          --zsh <($out/bin/opencode --completions zsh)
      '';
      meta = {
        description = "ai coding agent for the terminal";
        homepage = "https://github.com/anomalyco/opencode";
        license = lib.licenses.mit;
        sourceProvenance = [lib.sourceTypes.binaryNativeCode];
        platforms = builtins.attrNames platforms;
        mainProgram = "opencode";
      };
    };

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

  # bump from https://github.com/unraid/usb-creator-next/releases (asset digest
  # is hex sha256, convert with `nix hash to-sri sha256:<hex>`).
  unraid-usb-creator = let
    pname = "unraid-usb-creator";
    version = "2.0.11.1-unraid.1";
    src = final.fetchurl {
      url = "https://github.com/unraid/usb-creator-next/releases/download/v${version}/Unraid_USB_Creator-v${version}-desktop-x86_64.AppImage";
      hash = "sha256-9jiG3duFQ3H+qjDvksf/mY36qsgs1XaTvdtwSOP++cU=";
    };
    contents = final.appimageTools.extract {inherit pname version src;};
    unwrapped = final.appimageTools.wrapType2 {inherit pname version src;};
    # its own pkexec re-exec can't setuid inside bwrap, so sudo from outside;
    # xwayland-satellite only admits the session user, hence xhost.
    launcher = final.writeShellApplication {
      name = pname;
      runtimeInputs = [final.xhost];
      text = ''
        inner=${unwrapped}/bin/${pname}
        if [ "$EUID" -eq 0 ]; then exec "$inner" "$@"; fi
        xhost +SI:localuser:root >/dev/null
        trap 'xhost -SI:localuser:root >/dev/null' EXIT
        sudo "$inner" "$@"
      '';
    };
  in
    # no polkit agent in the session, so the launcher opens a terminal for sudo
    final.runCommandLocal "${pname}-${version}" {
      inherit pname version;
      meta = {
        description = "unraid usb flash boot drive creator";
        homepage = "https://github.com/unraid/usb-creator-next";
        license = final.lib.licenses.asl20;
        platforms = ["x86_64-linux"];
        mainProgram = pname;
      };
      passthru = {inherit contents unwrapped;};
    } ''
      install -Dm555 ${launcher}/bin/${pname} -t $out/bin
      mkdir -p $out/share/applications
      for f in ${contents}/usr/share/applications/*.desktop; do
        sed '/^Exec=/a Terminal=true' "$f" > "$out/share/applications/$(basename "$f")"
      done
      cp -r ${contents}/usr/share/icons $out/share/icons
    '';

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
