#!/bin/sh
# Write rustup-1.29.3-vendor.tar.gz, the crates that rustup's Cargo.lock names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/cargo-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/cargo-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    rustup-1.29.3-vendor.tar.gz rustup-1.29.3.tar.gz
