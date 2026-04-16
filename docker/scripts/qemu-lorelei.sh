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

QEMU=$INSTALL_DIR/qemu/bin/qemu-x86_64
LORELEI_GUEST_ROOT=$INSTALL_DIR/lorelei

LD_PRELOAD=$INSTALL_DIR/lorelei/lib/libLoreQEMUThreadHook.so \
LD_LIBRARY_PATH=$INSTALL_DIR/lorelei/lib:$INSTALL_DIR/lorelei/lib/x86_64-LoreHTL \
$QEMU -plugin $INSTALL_DIR/lorelei/lib/libLoreQEMUPlugin.so \
    -U LD_PRELOAD \
    -E LD_LIBRARY_PATH=$LORELEI_GUEST_ROOT/lib:$LORELEI_GUEST_ROOT/lib/x86_64-LoreGTL \
    "$@"
