# host identity lives here; configurations get generated from it and reach
# modules as the `host` specialArg
{
  inputs,
  self,
  ...
}: let
  inherit (inputs) nixpkgs home-manager nix-darwin;
  inherit (nixpkgs) lib;

  hosts = {
    wndr = {
      user = "chronos";
      system = "x86_64-linux";
      kind = "nixos";
    };
    portal = {
      user = "chronos";
      system = "x86_64-linux";
      kind = "nixos";
      hardware = ["framework-intel-core-ultra-series1"];
    };
    invictia = {
      user = "venus";
      system = "x86_64-linux";
      kind = "nixos";
      hardware = ["dell-xps-15-9530-nvidia"];
    };
    fae = {
      user = "chronos";
      system = "x86_64-linux";
      kind = "nixos";
    };
    neptune = {
      user = "davidliu";
      system = "aarch64-darwin";
      kind = "darwin";
      systemStateVersion = 6;
    };
    mars = {
      user = "davidl";
      system = "x86_64-linux";
      kind = "home";
    };
  };

  withDefaults = name: h:
    {
      inherit name;
      stateVersion = "26.11";
      hardware = [];
    }
    // h;
  allHosts = lib.mapAttrs withDefaults hosts;
  hostsOfKind = kind: lib.filterAttrs (_: h: h.kind == kind) allHosts;

  specialArgs = host: {
    inherit inputs self host;
    inherit (self) outputs;
  };
in {
  flake = {
    overlays.default = import ../overlays {inherit inputs;};

    nixosConfigurations = lib.mapAttrs (name: host:
      lib.nixosSystem {
        specialArgs = specialArgs host;
        modules =
          [
            inputs.disko.nixosModules.disko
            inputs.lanzaboote.nixosModules.lanzaboote
            ../system
            ../hosts/${name}/configuration.nix
          ]
          ++ lib.optional (builtins.pathExists ../hosts/${name}/hardware-configuration.nix)
          ../hosts/${name}/hardware-configuration.nix
          ++ map (m: inputs.nixos-hardware.nixosModules.${m}) host.hardware;
      })
    (hostsOfKind "nixos");

    darwinConfigurations = lib.mapAttrs (name: host:
      nix-darwin.lib.darwinSystem {
        specialArgs = specialArgs host;
        modules = [
          inputs.nix-homebrew.darwinModules.nix-homebrew
          ../system
          ../hosts/${name}/configuration.nix
        ];
      })
    (hostsOfKind "darwin");

    homeConfigurations = lib.mapAttrs' (name: host:
      lib.nameValuePair "${host.user}@${name}" (home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.${host.system};
        extraSpecialArgs = specialArgs host;
        modules = [
          ../home
          ../hosts/${name}/home.nix
        ];
      }))
    allHosts;
  };
}
