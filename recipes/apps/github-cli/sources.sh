#!/bin/sh
# Write github-cli-2.106.0-vendor.tar.gz, the modules that github-cli's go.sum names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/go-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/go-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    github-cli-2.106.0-vendor.tar.gz github-cli-2.106.0.tar.gz
