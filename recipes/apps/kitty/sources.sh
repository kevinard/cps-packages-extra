#!/usr/bin/env bash
set -euo pipefail
recipe_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
exec "$recipe_dir/../../../tools/go-vendor.sh" "$recipe_dir" "$1" kitty-0.51.1-vendor.tar.gz kitty-0.51.1.tar.xz
