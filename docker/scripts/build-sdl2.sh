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

git clone https://github.com/rover2024/SDL.git
cd SDL
git checkout lore-hlr-patched

cmake -B build -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_PREFIX=$INSTALL_DIR/SDL \
    -DSDL_STATIC=FALSE \
    -DSDL_SHARED=TRUE
cmake --build build --target all
cmake --build build --target install