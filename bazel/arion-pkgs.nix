let
  nixpkgs = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/619c39f6eac5d1ed6b8f073a9414baf7034b2356.tar.gz";
    sha256 = "sha256:1m4bsj927vplp8rd4fgb789cf897frgvcnp8q8w51bsycvjqzbd1";
  };
in
(import nixpkgs { system = "x86_64-linux"; }).pkgs
