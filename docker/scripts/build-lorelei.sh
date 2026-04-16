#!/usr/bin/env bash
set -euo pipefail

if ! [[ -v REPOS_DIR ]]; then
    echo "REPOS_DIR is not defined" >&2
    exit 1
fi

if ! [[ -v INSTALL_DIR ]]; then
    echo "INSTALL_DIR is not defined" >&2
    exit 1
fi

cd $REPOS_DIR
git clone https://github.com/rover2024/lorelei.git
cd lorelei

cmake -B build -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_PREFIX=$INSTALL_DIR/lorelei \
    -Dqmsetup_DIR=$INSTALL_DIR/qmsetup/lib/cmake/qmsetup \
    -DLORE_BUILD_GUEST_TARGETS=TRUE \
    -DLORE_BUILD_THUNKS=TRUE \
    -DLORE_BUILD_TOOLS=TRUE \
    -DLORE_VULKAN_INCLUDE_DIR=$REPOS_DIR/Vulkan-Headers/include \
    "-DLORE_SDL2_INCLUDE_DIR=$INSTALL_DIR/SDL/include;$INSTALL_DIR/SDL/include/SDL2"
cmake --build build --target all
cmake --build build --target install