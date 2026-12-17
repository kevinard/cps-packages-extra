# apps/fd

- Upstream: https://github.com/sharkdp/fd
- Releases: https://github.com/sharkdp/fd/releases
- Source: GitHub's archive of the `v10.5.2` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/fd

## Build

The crates come from `fd-10.5.2-vendor.tar.gz`, which `sources.sh` writes
with `tools/cargo-vendor.sh`. Upstream's default features. Arch links the
system jemalloc (`JEMALLOC_OVERRIDE`); the tree has no jemalloc, so
`tikv-jemalloc-sys` builds its bundled copy statically. `make
completions` writes the shell completions from the built binary.

## Tests

`cargo test` runs the unit and integration tests.

## License

fd is `MIT OR Apache-2.0`. The script installs the license files of the
vendored crates built into the binary under
`usr/share/licenses/fd/vendor/CRATE/`. The expression reduces the crates'
licenses: every crate offers MIT, `unicode-ident` adds Unicode-3.0 and the
bundled jemalloc BSD-2-Clause.
