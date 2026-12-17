#!/bin/sh
# Write stasis-1.7.0-vendor.tar.gz, the crates that stasis's Cargo.lock names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/cargo-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/cargo-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    stasis-1.7.0-vendor.tar.gz stasis-1.7.0.tar.gz
