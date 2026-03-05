#!/bin/bash
set -euo pipefail

GPG_KEY="C77273110E65D921EB476E42801F91E2A8F80172"
PKG_DIR="/home/jose/Downloads/sid/deb-packages-sid-amd64"
SOURCE_CHANGES="${PKG_DIR}/zeroc-ice_3.8.1-1_source.changes"

if ! command -v debsign &>/dev/null; then
    echo "Error: 'debsign' not found. Install with: sudo apt install devscripts"
    exit 1
fi

if ! gpg --list-secret-keys "$GPG_KEY" &>/dev/null; then
    echo "Error: GPG key $GPG_KEY not found in keyring"
    exit 1
fi

echo "==> Signing source changes: $(basename "$SOURCE_CHANGES")"
debsign -k "$GPG_KEY" "$SOURCE_CHANGES"

echo "Done!"
