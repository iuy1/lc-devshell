{
  description = "solve leetcode problems";

  inputs = {
    nixpkgs.url = "github:Nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs =
    {
      nixpkgs,
      flake-parts,
      ...
    }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      perSystem = { pkgs, ... }: {
        devShells.default =
          pkgs.mkShellNoCC.override
            {
              stdenv = pkgs.clangStdenv;
            }
            (
              let
                pyPack = pkgs.python314.withPackages (
                  p: with p; [
                    numpy
                    pytest
                  ]
                );
              in
              {
                packages = with pkgs; [
                  just
                  # c++
                  clang-tools
                  lldb
                  cmake
                  ninja
                  gtest
                  # py
                  pyPack
                  pyright
                ];
                shellHook = /* bash */ ''
                  export PYTHONPATH=${pyPack}/${pyPack.sitePackages}
                '';
              }
            );
      };
    };
}
