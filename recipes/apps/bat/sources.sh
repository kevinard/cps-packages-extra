#!/bin/sh
# Write bat-0.27.0-vendor.tar.gz, the crates that bat's Cargo.lock names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/cargo-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/cargo-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    bat-0.27.0-vendor.tar.gz bat-0.27.0.tar.gz
