#!/usr/bin/env bash
# Build the .rpm from dist/csd-blackbox (run PyInstaller first).
# Needs rpmbuild: "sudo apt install rpm" on Debian/Ubuntu.
set -e
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$HERE/../../.." && pwd)"
VERSION="$(python3 "$ROOT/packaging/version.py")"
python3 "$ROOT/packaging/version.py" check

rm -rf "$HERE/build"
rpmbuild -bb "$HERE/csd-blackbox.spec" \
    --define "_topdir $HERE/build" \
    --define "app_version $VERSION" \
    --define "src_dir $ROOT"

echo "Built: $(ls "$HERE"/build/RPMS/*/*.rpm)"
