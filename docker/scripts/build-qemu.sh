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
git clone https://github.com/rover2024/qemu.git
cd qemu
git checkout lorelei-try-patch

mkdir -p build/release
cd build/release
../../configure --target-list=x86_64-linux-user \
    --enable-plugins \
    --python=python3 \
    --prefix=$INSTALL_DIR/qemu
cp compile_commands.json ..

ninja
ninja install