{
  self,
  host,
  ...
}: {
  imports = [
    ./settings.nix
    ./defaults.nix
    ./security.nix
    ./packages.nix
    ./homebrew.nix
  ];

  system = {
    configurationRevision = self.rev or self.dirtyRev or null;
    primaryUser = host.user;
  };
}
