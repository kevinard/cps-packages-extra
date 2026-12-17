#!/bin/sh
# Write niri-26.04-vendor.tar.gz, the crates that niri's Cargo.lock names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/cargo-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/cargo-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    niri-26.04-vendor.tar.gz niri-26.04.tar.gz
