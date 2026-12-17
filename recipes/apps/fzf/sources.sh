#!/bin/sh
# Write fzf-0.75.0-vendor.tar.gz, the modules that fzf's go.sum names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/go-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/go-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    fzf-0.75.0-vendor.tar.gz fzf-0.75.0.tar.gz
