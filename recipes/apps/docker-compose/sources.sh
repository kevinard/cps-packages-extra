#!/bin/sh
# Write docker-compose-5.8.1-vendor.tar.gz, the modules that docker-compose's go.sum names, into DIR.
# Run by tools/build.sh and tools/update-pins.sh; see tools/go-vendor.sh.
set -eu
exec "$(dirname -- "$0")/../../../tools/go-vendor.sh" "$(dirname -- "$0")" "${1:?usage: sources.sh DIR}" \
    docker-compose-5.8.1-vendor.tar.gz docker-compose-5.8.1.tar.gz
