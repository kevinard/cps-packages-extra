#!/bin/sh
# Write ripgrep-16.0.0-vendor.tar.gz, the crates that ripgrep's Cargo.lock names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/cargo-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/cargo-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    ripgrep-16.0.0-vendor.tar.gz ripgrep-16.0.0.tar.gz
