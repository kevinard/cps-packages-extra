#!/bin/sh
# Write libpathrs-0.2.7-vendor.tar.gz, the crates that libpathrs's Cargo.lock names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/cargo-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/cargo-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    libpathrs-0.2.7-vendor.tar.gz libpathrs-0.2.7.tar.xz
