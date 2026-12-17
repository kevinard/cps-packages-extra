#!/bin/sh
# Write git-delta-0.23.0-vendor.tar.gz, the crates that git-delta's Cargo.lock names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/cargo-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/cargo-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    git-delta-0.23.0-vendor.tar.gz git-delta-0.23.0.tar.gz
