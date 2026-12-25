#!/usr/bin/env bash
# Run canopa-tools at the commit pinned in canopa-tools.pin, with the CPS that
# tools/cps.sh builds (or CPS_BIN).
#
# usage: tools/canopa-tools.sh COMMAND [ARG...]
#
# It is built once per commit into .cache/canopa-tools/COMMIT/, from the URL in
# canopa-tools.pin or from CANOPA_TOOLS_SOURCE, a checkout or URL.
set -euo pipefail

top=$(cd -- "$(dirname -- "$0")/.." && pwd)
cache=${CPS_TREE_CACHE:-$top/.cache}
die() { printf '%s: %s\n' "${0##*/}" "$*" >&2; exit 1; }
note() { printf '==> %s\n' "$*" >&2; }

commit=$(sed -n 's/^TOOLS_COMMIT=//p' "$top/canopa-tools.pin")
url=$(sed -n 's/^TOOLS_URL=//p' "$top/canopa-tools.pin")
[[ $commit =~ ^[0-9a-f]{40}$ ]] || die "canopa-tools.pin has no full commit ID: $commit"
source=${CANOPA_TOOLS_SOURCE:-$url}
dir=$cache/canopa-tools/$commit

if [[ ! -x $dir/bin/canopa-tools ]]; then
    note "building canopa-tools $commit from $source"
    rm -rf -- "$dir" "$dir.tmp"
    mkdir -p -- "$cache/canopa-tools"
    git clone --quiet --no-checkout -- "$source" "$dir.tmp" >&2
    git -C "$dir.tmp" checkout --quiet --detach "$commit" >&2
    (cd -- "$dir.tmp" && cargo install --quiet --locked --path . --root . >&2)
    rm -rf -- "$dir.tmp/target"
    mv -- "$dir.tmp" "$dir"
fi

CPS_BIN=${CPS_BIN:-$("$top/tools/cps.sh")}
export CPS_BIN
exec "$dir/bin/canopa-tools" "$@"
