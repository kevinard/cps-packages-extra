#!/bin/sh
# Write chezmoi-2.74.2-vendor.tar.gz, the modules that chezmoi's go.sum names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/go-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/go-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    chezmoi-2.74.2-vendor.tar.gz chezmoi-2.74.2.tar.gz
