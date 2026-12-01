{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    systems.url = "github:nix-systems/default";
  };

  outputs = inputs @ {
    flake-parts,
    systems,
    ...
  }:
    flake-parts.lib.mkFlake {inherit inputs;} {
      systems = import systems;

      perSystem = {pkgs, ...}: let
        ghc = pkgs.haskellPackages.ghcWithPackages (
          hp:
            with hp; [
              array
              bytestring
              containers
              hashable
              linear
              megaparsec
              mtl
              parsec
              parser-combinators
              regex-tdfa
              search-algorithms
              split
              text
              unordered-containers
              vector
            ]
        );
      in {
        formatter = pkgs.alejandra;

        devShells.default = pkgs.mkShellNoCC {
          name = "aoc-2026";

          packages = [
            ghc
            pkgs.haskell-language-server
            pkgs.hlint
            pkgs.ormolu

            pkgs.alejandra
          ];
        };
      };
    };
}
