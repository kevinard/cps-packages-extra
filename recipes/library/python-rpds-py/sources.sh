#!/bin/sh
# Write rpds_py-2026.12.2-vendor.tar.gz, the crates that rpds-py's Cargo.lock names, into DIR.
# Run by canopa-tools update-pins; see tools/cargo-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/cargo-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    rpds_py-2026.12.2-vendor.tar.gz rpds_py-2026.12.2.tar.gz
