#!/bin/sh
# Write mise-2026.12.2-vendor.tar.gz, the crates that mise's Cargo.lock names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/cargo-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/cargo-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    mise-2026.12.2-vendor.tar.gz mise-2026.12.2.tar.gz
