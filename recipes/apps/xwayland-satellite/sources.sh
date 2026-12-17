#!/bin/sh
# Write xwayland-satellite-0.8.3-vendor.tar.gz, the crates that xwayland-satellite's Cargo.lock names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/cargo-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/cargo-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    xwayland-satellite-0.8.3-vendor.tar.gz xwayland-satellite-0.8.3.tar.gz
