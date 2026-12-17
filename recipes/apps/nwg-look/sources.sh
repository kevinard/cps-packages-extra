#!/bin/sh
# Write nwg-look-1.2.1-vendor.tar.gz, the modules that nwg-look's go.sum names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/go-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/go-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    nwg-look-1.2.1-vendor.tar.gz nwg-look-1.2.1.tar.gz
