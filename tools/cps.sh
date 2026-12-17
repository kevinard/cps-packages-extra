#!/usr/bin/env bash
# Locate or build the cps commit pinned in cps.pin and print the binary path.
#
# usage: tools/cps.sh
#
# Reuses an already-built binary in ../cps-packages/.cache/cps/COMMIT/bin/cps
# (or $CPS_TREE_UPSTREAM_CANOPA/cps/COMMIT/bin/cps) when present, otherwise
# builds from CPS_SOURCE (or CPS_URL in cps.pin) into .cache/cps/COMMIT/.
set -euo pipefail

top=$(cd -- "$(dirname -- "$0")/.." && pwd)
cache=${CPS_TREE_CACHE:-$top/.cache}
canopa_cache=${CPS_TREE_UPSTREAM_CANOPA:-$top/../cps-packages/.cache}

die() { printf '%s: %s\n' "${0##*/}" "$*" >&2; exit 1; }
note() { printf '==> %s\n' "$*" >&2; }

(($# == 0)) || die 'usage: tools/cps.sh'

CPS_COMMIT=$(sed -n 's/^CPS_COMMIT=//p' "$top/cps.pin")
CPS_URL=$(sed -n 's/^CPS_URL=//p' "$top/cps.pin")
[[ $CPS_COMMIT =~ ^[0-9a-f]{40}$ ]] || die "cps.pin has no full commit ID: $CPS_COMMIT"

shared=$canopa_cache/cps/$CPS_COMMIT/bin/cps
if [[ -x $shared ]]; then
    printf '%s\n' "$shared"
    exit 0
fi

source=${CPS_SOURCE:-$CPS_URL}
out=$cache/cps/$CPS_COMMIT
binary=$out/bin/cps

git_dir() {
    if [[ -d $source ]]; then
        git -C "$source" rev-parse --git-dir >/dev/null 2>&1 || die "$source is not a Git checkout"
        printf '%s\n' "$source"
        return
    fi
    local clone=$cache/cps/git
    if [[ ! -d $clone ]]; then
        git clone --quiet --bare --filter=blob:none -- "$source" "$clone" >&2
    fi
    if ! git -C "$clone" cat-file -e "$CPS_COMMIT^{commit}" 2>/dev/null; then
        git -C "$clone" fetch --quiet origin "$CPS_COMMIT" >&2
    fi
    printf '%s\n' "$clone"
}

if [[ ! -x $binary ]]; then
    repo=$(git_dir)
    git -C "$repo" cat-file -e "$CPS_COMMIT^{commit}" 2>/dev/null \
        || die "commit $CPS_COMMIT is not in $source; fetch it or set CPS_SOURCE"
    note "building cps $CPS_COMMIT from $source"
    rm -rf -- "$out.tmp"
    mkdir -p -- "$out.tmp/src"
    git -C "$repo" archive --format=tar "$CPS_COMMIT" | tar -x -C "$out.tmp/src"
    (
        cd -- "$out.tmp/src"
        CARGO_TARGET_DIR=$cache/cps/target cargo build --release --locked --bin cps >&2
    )
    install -Dm755 "$cache/cps/target/release/cps" "$out.tmp/bin/cps"
    rm -rf -- "$out.tmp/src"
    rm -rf -- "$out"
    mv -- "$out.tmp" "$out"
fi

printf '%s\n' "$binary"
