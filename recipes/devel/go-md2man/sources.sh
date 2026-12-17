#!/bin/sh
# Write go-md2man-2.0.7-vendor.tar.gz, the modules that go-md2man's go.sum names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/go-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/go-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    go-md2man-2.0.7-vendor.tar.gz go-md2man-2.0.7.tar.gz
