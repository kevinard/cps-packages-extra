#!/usr/bin/env bash
# Write the vendored modules of a Go source as a reproducible archive for sources.sh.
#
# usage: tools/go-vendor.sh RECIPE_DIR DIR OUTPUT SOURCE [MODULE_DIR]
set -euo pipefail

top=$(cd -- "$(dirname -- "$0")/.." && pwd)
cache=${CPS_TREE_CACHE:-$top/.cache}
arch=$(uname -m)
die() { printf '%s: %s\n' "${0##*/}" "$*" >&2; exit 1; }
note() { printf '==> %s\n' "$*" >&2; }
sha() { sha256sum -- "$1" | cut -d' ' -f1; }

recipe_source() {
    local recipe_dir=$1 dir=$2 name=$3 work=$4 candidate url
    for candidate in "$dir/$name" "$recipe_dir/$name" "$cache/distfiles/$name"; do
        if [[ -f $candidate ]]; then
            printf '%s\n' "$candidate"
            return
        fi
    done
    url=$(awk -v name="$name" '
        $0 ~ "^    source \"" name "\".* \\{$" { inside = 1; next }
        inside && /^    \}$/ { exit }
        inside && /^        url "[^"]*"$/ { split($0, field, "\""); print field[2]; exit }
    ' "$recipe_dir/build.kdl")
    [[ -n $url ]] || die "$recipe_dir/build.kdl: source $name has no URL"
    note "downloading $url"
    curl --fail --silent --show-error --location --proto '=https' --proto-redir '=https' \
        --max-redirs 10 -o "$work/$name" -- "$url"
    printf '%s\n' "$work/$name"
}

(($# == 4 || $# == 5)) || die 'usage: tools/go-vendor.sh RECIPE_DIR DIR OUTPUT SOURCE [MODULE_DIR]'
recipe_dir=$1 dir=$2 output=$3 source=$4 module_dir=${5:-.}
recipe=$recipe_dir/build.kdl
[[ -f $dir/$output ]] && exit 0
case $output in
    *.tar.gz | *.tar.zst) ;;
    *) die "$output: the archive must end in .tar.gz or .tar.zst" ;;
esac
epoch=$(sed -n -E 's/^build architecture="[^"]*" epoch=([0-9]+).*/\1/p' "$recipe")
[[ -n $epoch ]] || die "$recipe: no epoch"

host_go_version=1.27.4
declare -A host_go_sha256=(
    [x86_64]=7226736c2339719cda28fbf3a54d71aa63bcefe376e98cef00034268dab24840
    [aarch64]=3392582988a273a87ab5043ee1b2c9c17a2c3c00580bf9326c47a2e0aaaeac92
)
host_go() {
    if [[ -n ${GO:-} ]]; then
        printf '%s\n' "$GO"
        return
    elif command -v go > /dev/null; then
        command -v go
        return
    fi
    local goarch root=$cache/go-host/go$host_go_version
    case $arch in
        x86_64) goarch=amd64 ;;
        aarch64) goarch=arm64 ;;
        *) die "no pinned Go release for $arch; put go on the PATH" ;;
    esac
    if [[ ! -x $root/bin/go ]]; then
        local name=go$host_go_version.linux-$goarch.tar.gz tmp
        mkdir -p -- "$cache/go-host" "$cache/tmp"
        tmp=$(mktemp -d "$cache/tmp/go-host.XXXXXXXX")
        note "downloading https://go.dev/dl/$name"
        curl --fail --silent --show-error --location --proto '=https' --proto-redir '=https' \
            --max-redirs 10 -o "$tmp/$name" -- "https://go.dev/dl/$name"
        [[ $(sha "$tmp/$name") == "${host_go_sha256[$arch]}" ]] || die "$name: SHA-256 mismatch"
        tar -xf "$tmp/$name" -C "$tmp"
        rm -rf -- "$root"
        mv -- "$tmp/go" "$root"
        rm -rf -- "$tmp"
    fi
    printf '%s\n' "$root/bin/go"
}
go=$(host_go)

umask 022
mkdir -p -- "$cache/tmp"
work=$(mktemp -d "$cache/tmp/go-vendor.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT

archive=$(recipe_source "$recipe_dir" "$dir" "$source" "$work")
mkdir -- "$work/src"
tar -xf "$archive" -C "$work/src"
shopt -s nullglob
roots=("$work"/src/*/)
shopt -u nullglob
((${#roots[@]} == 1)) || die "$source: expected one top-level directory"
module=${roots[0]}$module_dir
[[ -f $module/go.mod ]] || die "$source: no go.mod in $module_dir"
[[ ! -e $module/vendor ]] || die "$source already vendors its modules in $module_dir"
(
    cd -- "$module"
    env GOTOOLCHAIN=local GOFLAGS=-modcacherw GOWORK=off \
        GOMODCACHE="$cache/go-mod" GOCACHE="$work/gocache" GOPATH="$work/gopath" \
        "$go" mod vendor
)
[[ -f $module/vendor/modules.txt ]] || die "$source: go mod vendor wrote no vendor/modules.txt"
tar --sort=name --format=gnu --mtime="@$epoch" --owner=0 --group=0 --numeric-owner \
    --mode='u+rw,go+r,go-w' -C "$module" -cf "$work/vendor.tar" vendor
case $output in
    *.tar.gz) gzip -n -9 < "$work/vendor.tar" > "$work/$output" ;;
    *.tar.zst) zstd -q -19 --no-progress -o "$work/$output" "$work/vendor.tar" ;;
esac
mkdir -p -- "$dir"
mv -- "$work/$output" "$dir/$output"
note "wrote $dir/$output (epoch $epoch)" >&2
