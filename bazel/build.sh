#!/bin/sh

set -eux

# Everything goes in a temporary directory, not the checkout, which may be on a
# slow network file system. LAYERS_DIR, if set, is where the base image goes as
# an OCI layout, for builds that can't read the local docker images (buildx).
SRC="$(cd "$(dirname "$0")" && pwd)"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
cd "$WORK"

# Install nix if it's not there yet (e.g. on Github Actions).
if ! which nix-shell; then
  curl -L https://nixos.org/nix/install -o install.sh
  sh install.sh --no-daemon --no-channel-add --yes
  . "$HOME/.nix-profile/etc/profile.d/nix.sh"
  nix-channel --add https://github.com/NixOS/nixpkgs/archive/2786a2a72088ecf32aea5b3ec52099e6a7cff78f.tar.gz nixpkgs
  nix-channel --update
fi

# Build a docker image.
ARION="arion --file $SRC/arion-compose.nix --pkgs $SRC/arion-pkgs.nix"
nix-shell -p arion --run "$ARION build"
IMAGE="$(nix-shell -p arion --run "$ARION config" | grep -o 'ghcr.io/toktok/bazel:.*')"

docker tag "$IMAGE" "ghcr.io/toktok/bazel:base"

if [ "${LAYERS_DIR:-}" != "" ]; then
  mkdir -p "$LAYERS_DIR"
  docker save "ghcr.io/toktok/bazel:base" | tar -x -C "$LAYERS_DIR"
fi
