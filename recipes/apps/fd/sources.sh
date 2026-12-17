#!/bin/sh
# Write fd-10.5.2-vendor.tar.gz, the crates that fd's Cargo.lock names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/cargo-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/cargo-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    fd-10.5.2-vendor.tar.gz fd-10.5.2.tar.gz
