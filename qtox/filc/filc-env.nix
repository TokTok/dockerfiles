# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright © 2026 The TokTok team

# Evaluates github:mbrock/filnix without requiring Nix flakes, using exact
# flake narHashes so derivations match filc.cachix.org and cache.nixos.org.
# Only fetches pre-built toolchain and core C libraries (0 Nix builds) plus
# the upstream Fil-C patches used for the desktop stack in Dockerfile.filc-appimage.
{
  system ? builtins.currentSystem,
}:
let
  filnix = builtins.fetchTarball {
    url = "https://github.com/mbrock/filnix/archive/63de00f4736c2d44e0dee9535d057b2d92bd555f.tar.gz";
    sha256 = "sha256:BgGBf5uIs8Jlx3Bl0/KLZ7/5rr7rHAN3VrHknwNkqWw=";
  };
  nixpkgs = builtins.fetchTarball {
    url = "https://github.com/lessrest/filnixpkgs/archive/e63b0a23269986c74f22d6833d633a8bd70db9de.tar.gz";
    sha256 = "sha256:BI6dUzVKGVh2H8i1E/A7T9i4RUqwiFIUOPkuyIskrBw=";
  };
  nixlib = import (nixpkgs + "/lib");
  filnixPkgs = import (filnix + "/flake/pkgs.nix") {
    self = filnix;
    inherit nixpkgs nixlib system;
  };
  pkgs = filnixPkgs.pkgs;
  pkgsFilc = filnixPkgs.pkgsFilc;

  sysroot = pkgs.buildEnv {
    name = "filc-sysroot";
    paths = [
      pkgsFilc.bzip2
      pkgsFilc.expat
      pkgsFilc.libffi
      pkgsFilc.libiconv
      pkgsFilc.libxml2
      pkgsFilc.openssl
      pkgsFilc.pcre2
      pkgsFilc.xz
      pkgsFilc.zlib
      pkgsFilc.zstd
    ];
    extraOutputsToInstall = [
      "out"
      "dev"
    ];
    pathsToLink = [
      "/include"
      "/lib"
      "/share"
    ];
  };

  patches = pkgs.runCommand "filc-patches" { } ''
    mkdir -p "$out"
    cp \
      "${filnix}/patches/alsa-link-warning.patch" \
      "${filnix}/patches/alsa-seq-unpacked-pointers.patch" \
      "${filnix}/patches/fontconfig-2.18-filc.patch" \
      "${filnix}/patches/libxkbcommon-version-scripts.patch" \
      "${filnix}/patches/qt5-forkfd-fork.patch" \
      "${filnix}/patches/qt6-base-filc.patch" \
      "${filnix}/patches/qt6-container-rotate-filc.patch" \
      "${filnix}/ports/patch/dbus-1.16.2.patch" \
      "${filnix}/ports/patch/pulseaudio-17.0.patch" \
      "${filnix}/ports/patch/wayland-1.24.0.patch" \
      "$out/"
  '';
in
{
  filcc = filnixPkgs.filcc;
  inherit sysroot patches;
  env = pkgs.runCommand "filc-qtox-base-env" { } ''
    mkdir -p "$out"
    ln -s "${filnixPkgs.filcc}" "$out/filcc"
    ln -s "${sysroot}" "$out/sysroot"
    ln -s "${patches}" "$out/patches"
  '';
}
