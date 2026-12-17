#!/bin/sh
# Write tree-sitter-0.26.9-vendor.tar.gz, the crates that tree-sitter's Cargo.lock names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/cargo-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/cargo-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    tree-sitter-0.26.9-vendor.tar.gz tree-sitter-0.26.9.tar.gz
