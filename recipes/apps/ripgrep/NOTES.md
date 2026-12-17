# apps/ripgrep

- Upstream: https://github.com/BurntSushi/ripgrep
- Releases: https://github.com/BurntSushi/ripgrep/releases
- Source: GitHub's archive of the `16.0.0` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/ripgrep

## Build

The crates come from `ripgrep-16.0.0-vendor.tar.gz`, which `sources.sh`
writes with `tools/cargo-vendor.sh`. Built with the `pcre2` feature, as
Arch does; `pcre2-sys` links the system `library/pcre2` through
pkg-config. The completions and the man page come from `rg --generate`.

## Tests

`cargo test` runs the unit and integration tests.

## License

ripgrep is `Unlicense OR MIT`. The binary links the vendored crates
statically, so the script installs the license files of the crates built
for it under `usr/share/licenses/ripgrep/vendor/CRATE/`. The expression
reduces the crates' licenses: every crate offers MIT, and `pcre2-sys`
adds BSD-3-Clause.
