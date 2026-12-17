#!/bin/sh
# Write yazi-26.9.1-vendor.tar.gz, the crates that yazi's Cargo.lock names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/cargo-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/cargo-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    yazi-26.9.1-vendor.tar.gz yazi-26.9.1.tar.gz
