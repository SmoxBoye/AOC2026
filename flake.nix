{
  description = "Go project flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        packages.default = pkgs.buildGoModule {
          pname = "AOC2026";
          version = "0.1.0";
          src = ./.;

          # Use `null` if you have no external dependencies or vendor/ is committed.
          # Otherwise, run `nix build` with `fakeHash` and replace it with the output hash.
          vendorHash = pkgs.lib.fakeHash;
        };

        devShells.default = pkgs.mkShell {
          # In newer nixpkgs, `packages` is preferred over `buildInputs` for mkShell
          packages = with pkgs; [
            go
            gopls
            gotools
            golangci-lint
          ];
        };
      }
    );
}
