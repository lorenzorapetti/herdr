# herdr

[herdr-app](https://github.com/herdrdev/herdr-app) and herdr-core for Nix, taken
from [numtide/llm-agents.nix](https://github.com/numtide/llm-agents.nix) so both
come prebuilt from its binary cache.

## Usage

```sh
nix run github:lorenzorapetti/herdr
```

or as a flake input:

```nix
inputs.herdr.url = "github:lorenzorapetti/herdr";
# ...
home.packages = [inputs.herdr.packages.${system}.herdr-app];
```

## Updates

A daily GitHub Action runs `nix flake update` and commits the lock once the
packages build. New herdr releases land here once llm-agents.nix packages them.

## Development

The dev shell comes from [devenv](https://devenv.sh) (`devenv shell`, or direnv).
`nix run` starts the app and `nix fmt` formats with alejandra.
