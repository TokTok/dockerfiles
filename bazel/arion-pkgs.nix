let
  nixpkgs = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/f4b8fa8a823ecf1d03837dc35ddc407cd65b441e.tar.gz";
    sha256 = "sha256:0mzddph9j41j2pgw81q977x1mb996rn9fa2fh87rx5s9jm2igc59";
  };
in
(import nixpkgs { system = "x86_64-linux"; }).pkgs
