{pkgs, ...}: {
  # This repo only re-exports herdr-app: the shell is Nix tooling.
  languages.nix.enable = true;

  packages = [pkgs.alejandra];
}
