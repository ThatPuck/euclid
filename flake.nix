{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShell = pkgs.mkShell {
          venvDir = "./.venv";
          buildInputs = with pkgs; [
            python3
            python3Packages.python
            python3Packages.ipykernel
            python3Packages.venvShellHook
            python3Packages.pip
            python3Packages.numpy

            nushell
            git            
          ];
          postShellHook = ''
            unset SOURCE_DATE_EPOCH
            nu
          '';
        };
      }
    );
}
