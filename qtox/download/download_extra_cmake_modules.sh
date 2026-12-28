#!/usr/bin/env bash

# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright © 2024-2025 The TokTok team

set -euo pipefail

# https://invent.kde.org/frameworks/extra-cmake-modules/-/tags
# macOS 10.15 builds use Qt 6.6, too old for newer KDE Frameworks.
if [ "$MACOS_MINIMUM_SUPPORTED_VERSION" = "10.15" ]; then
  EXTRA_CMAKE_MODULES_VERSION=6.9.0
  EXTRA_CMAKE_MODULES_HASH=3d33dbfc39a7001bf573aee2a9782f3dc7b66e12cdd12af465682f42f4e35e69
else
  EXTRA_CMAKE_MODULES_VERSION=6.31.0
  EXTRA_CMAKE_MODULES_HASH=be7a53f3712da42727d78adaef5219d2e990338da24204badde6bd027ab93ecf
fi

source "$(dirname "$(realpath "$0")")/common.sh"

download_verify_extract_tarball \
  "https://github.com/KDE/extra-cmake-modules/archive/refs/tags/v$EXTRA_CMAKE_MODULES_VERSION.tar.gz" \
  "$EXTRA_CMAKE_MODULES_HASH"
