let
  nixpkgs = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/5845f98838c97f955775009bea141c8e442b692c.tar.gz";
    sha256 = "sha256:09v3m97lgv508pqwvzviy2v2cx84chrqdjihpzxh98dpfh09jl7m";
  };
in
(import nixpkgs { system = "x86_64-linux"; }).pkgs
