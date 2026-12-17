#!/bin/sh
# Write ast-grep-0.51.1-vendor.tar.gz, the crates that ast-grep's Cargo.lock names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/cargo-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/cargo-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    ast-grep-0.51.1-vendor.tar.gz ast-grep-0.51.1.tar.gz
