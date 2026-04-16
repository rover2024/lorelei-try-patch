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
git clone --recursive https://github.com/stdware/qmsetup.git
cd qmsetup

cmake -B build -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_PREFIX=$INSTALL_DIR/qmsetup
cmake --build build --target all
cmake --build build --target install