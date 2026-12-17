#!/bin/sh
# Write rav1e-0.8.1-vendor.tar.gz, the crates that rav1e's Cargo.lock names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/cargo-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/cargo-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    rav1e-0.8.1-vendor.tar.gz rav1e-0.8.1.tar.gz
