{
  description = "ndlocr-lite dev shell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [ python312 ruff git jq ];

          shellHook = ''
            echo "ndlocr-lite: python=$(python3 --version), ruff=$(ruff --version)"
          '';
        };
      });
}
