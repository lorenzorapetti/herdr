# Installs herdr-app. Its config and mods in ~/.config/herdr-app will go here.
{self}: {pkgs, ...}: let
  packages = self.packages.${pkgs.stdenv.hostPlatform.system};
in {
  home.packages = [
    packages.herdr-app
    packages.herdr-core
  ];
}
