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
git clone https://github.com/KhronosGroup/Vulkan-Headers.git