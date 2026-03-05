#!/bin/bash
set -euo pipefail

PKG_DIR="/home/jose/Downloads/sid/deb-packages-sid-amd64"
SOURCE_CHANGES="${PKG_DIR}/zeroc-ice_3.8.1-1_source.changes"
DRY_RUN=""

if [[ "${1:-}" == "--dry-run" || "${1:-}" == "-n" ]]; then
    DRY_RUN="--simulate"
    echo "==> DRY RUN mode (no actual upload)"
fi

if ! command -v dput &>/dev/null; then
    echo "Error: 'dput' not found. Install with: sudo apt install dput"
    exit 1
fi

echo "==> Uploading to ftp-master (Debian unstable)..."
dput $DRY_RUN ftp-master "$SOURCE_CHANGES"

echo "Done!"
