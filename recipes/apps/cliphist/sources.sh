#!/bin/sh
# Write cliphist-0.7.0-vendor.tar.gz, the modules that cliphist's go.sum names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/go-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/go-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    cliphist-0.7.0-vendor.tar.gz cliphist-0.7.0.tar.gz
