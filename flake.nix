{
  description = "herdr-app, from numtide/llm-agents.nix";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    systems.url = "github:nix-systems/default-linux";
    # Its own nixpkgs is kept so both packages come from numtide's binary cache.
    llm-agents.url = "github:numtide/llm-agents.nix";
  };

  outputs = {
    self,
    nixpkgs,
    systems,
    llm-agents,
  }: let
    forEachSystem = f:
      nixpkgs.lib.genAttrs (import systems) (system: f nixpkgs.legacyPackages.${system});
  in {
    # The dev shell lives in devenv.nix; this flake is for installing the program.
    packages = forEachSystem (pkgs: let
      inherit (pkgs.stdenv.hostPlatform) system;
    in {
      # herdr-app's wrapper falls back to this herdr-core when none is installed.
      inherit (llm-agents.packages.${system}) herdr-app herdr-core;
      default = self.packages.${system}.herdr-app;
    });

    apps = forEachSystem (pkgs: {
      default = {
        type = "app";
        program = pkgs.lib.getExe self.packages.${pkgs.stdenv.hostPlatform.system}.herdr-app;
      };
    });

    homeModules.default = import ./nix/home-module.nix {inherit self;};

    formatter = forEachSystem (pkgs: pkgs.alejandra);
  };
}
