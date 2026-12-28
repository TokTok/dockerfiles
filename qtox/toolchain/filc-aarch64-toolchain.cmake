# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright © 2026 The TokTok team

set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR aarch64)

set(CMAKE_C_COMPILER /opt/filc-aarch64/bin/aarch64-unknown-linux-gnu-clang)
set(CMAKE_CXX_COMPILER /opt/filc-aarch64/bin/aarch64-unknown-linux-gnu-clang++)
set(CMAKE_AR /opt/filc-aarch64/bin/aarch64-unknown-linux-gnu-ar)
set(CMAKE_RANLIB /opt/filc-aarch64/bin/aarch64-unknown-linux-gnu-ranlib)
set(CMAKE_NM /opt/filc-aarch64/bin/aarch64-unknown-linux-gnu-nm)
set(CMAKE_STRIP /opt/filc-aarch64/bin/aarch64-unknown-linux-gnu-strip)

set(CMAKE_FIND_ROOT_PATH /opt/filc-sysroot /opt/filc-qt /opt/buildhome/host/qt)
set(CMAKE_PREFIX_PATH /opt/filc-sysroot /opt/filc-qt)

set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)

set(CMAKE_C_FLAGS_INIT "-fPIC -I/opt/filc-sysroot/include")
set(CMAKE_CXX_FLAGS_INIT "-fPIC -I/opt/filc-sysroot/include")
# Static-PIE with 16KB LOAD alignment for Android 15+ (4KB and 16KB page kernels).
set(CMAKE_EXE_LINKER_FLAGS_INIT "-static -Wl,-z,max-page-size=16384 -L/opt/filc-sysroot/lib")
