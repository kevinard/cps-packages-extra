#!/usr/bin/env bash
# Write the vendored crates of a Rust source as a reproducible archive for sources.sh.
#
# usage: tools/cargo-vendor.sh RECIPE_DIR DIR OUTPUT SOURCE [LOCKFILE]
set -euo pipefail

top=$(cd -- "$(dirname -- "$0")/.." && pwd)
cache=${CPS_TREE_CACHE:-$top/.cache}
die() { printf '%s: %s\n' "${0##*/}" "$*" >&2; exit 1; }
note() { printf '==> %s\n' "$*" >&2; }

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

(($# == 4 || $# == 5)) || die 'usage: tools/cargo-vendor.sh RECIPE_DIR DIR OUTPUT SOURCE [LOCKFILE]'
recipe_dir=$1 dir=$2 output=$3 source=$4 lockfile=${5:-}
recipe=$recipe_dir/build.kdl
[[ -f $dir/$output ]] && exit 0
case $output in
    *.tar.gz | *.tar.zst) ;;
    *) die "$output: the archive must end in .tar.gz or .tar.zst" ;;
esac
epoch=$(sed -n -E 's/^build architecture="[^"]*" epoch=([0-9]+).*/\1/p' "$recipe")
[[ -n $epoch ]] || die "$recipe: no epoch"
umask 022
mkdir -p -- "$cache/tmp"
work=$(mktemp -d "$cache/tmp/cargo-vendor.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT

archive=$(recipe_source "$recipe_dir" "$dir" "$source" "$work")
mkdir -- "$work/src" "$work/out"
tar -xf "$archive" -C "$work/src"
shopt -s nullglob
roots=("$work"/src/*/)
shopt -u nullglob
((${#roots[@]} == 1)) || die "$source: expected one top-level directory"
root=${roots[0]}
if [[ -n $lockfile ]]; then
    cp -- "$(recipe_source "$recipe_dir" "$dir" "$lockfile" "$work")" "$root/Cargo.lock"
fi
[[ -f $root/Cargo.lock ]] || die "$source has no Cargo.lock; give one as LOCKFILE"
(
    cd -- "$root"
    CARGO_HOME=$cache/cargo-home cargo vendor --locked --versioned-dirs "$work/out/vendor" \
        > "$work/vendor-config.toml" 2> "$work/vendor.log" || { cat -- "$work/vendor.log" >&2; exit 1; }
)
mkdir -- "$work/out/cargo-home"
cat > "$work/out/cargo-home/config.toml" <<'CONFIG'
[source.crates-io]
replace-with = "vendored-sources"

[source.vendored-sources]
directory = "/build/blfs-support/rust-tools-vendor/vendor"

[net]
offline = true
CONFIG
awk '/^\[source\."git\+/ { keep = 1 } /^\[source\.(crates-io|vendored-sources)\]/ { keep = 0 }
    keep && !/^directory/' "$work/vendor-config.toml" >> "$work/out/cargo-home/config.toml"
tar --sort=name --format=gnu --mtime="@$epoch" --owner=0 --group=0 --numeric-owner \
    -C "$work/out" -cf "$work/vendor.tar" vendor cargo-home
case $output in
    *.tar.gz) gzip -n -9 < "$work/vendor.tar" > "$work/$output" ;;
    *.tar.zst) zstd -q -19 --no-progress -o "$work/$output" "$work/vendor.tar" ;;
esac
mkdir -p -- "$dir"
mv -- "$work/$output" "$dir/$output"
note "wrote $dir/$output (epoch $epoch)" >&2
