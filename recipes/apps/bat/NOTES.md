# apps/bat

- Upstream: https://github.com/sharkdp/bat
- Releases: https://github.com/sharkdp/bat/releases
- Source: GitHub's archive of the `v0.27.0` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/bat

## Build

The crates come from `bat-0.27.0-vendor.tar.gz`, which `sources.sh` writes
with `tools/cargo-vendor.sh`. Upstream's default features; the git
integration uses gix, so no libgit2 is needed. `RUSTONIG_DYNAMIC_LIBONIG=1`
links the system Oniguruma (`library/oniguruma`), as Arch does. `build.rs`
writes the man page and the completions under `OUT_DIR/assets`, where the
script picks them up.

## Tests

`cargo test` runs the unit, integration and snapshot tests. `devel/git` is
in the toolchain for the diff tests, which build repositories with git.

## License

bat is `MIT OR Apache-2.0`. The script installs the license files of the
vendored crates built into the binary under
`usr/share/licenses/bat/vendor/CRATE/`. The expression is the AND of the
crates' licenses, with MIT chosen where a crate offers it: Apache-2.0
(bytesize, gix-imara-diff, unicode-bom), BSD-2-Clause (git-version),
BSD-3-Clause (encoding_rs), LGPL-3.0-or-later (ansi_colours), Unicode-3.0
(unicode-ident) and Zlib (foldhash, zlib-rs).
