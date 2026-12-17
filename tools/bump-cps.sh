#!/usr/bin/env bash
# Move cps.pin to another CPS commit and ensure it builds.
#
# usage: [CPS_SOURCE=PATH-or-URL] tools/bump-cps.sh COMMIT
set -euo pipefail

top=$(cd -- "$(dirname -- "$0")/.." && pwd)
die() { printf '%s: %s\n' "${0##*/}" "$*" >&2; exit 1; }
note() { printf '==> %s\n' "$*" >&2; }

commit=${1:?usage: tools/bump-cps.sh COMMIT}
[[ $commit =~ ^[0-9a-f]{40}$ ]] || die 'give the full 40-character commit ID'
sed -i "s/^CPS_COMMIT=.*/CPS_COMMIT=$commit/" "$top/cps.pin"
"$top/tools/cps.sh" >/dev/null
note "pinned CPS $commit"
