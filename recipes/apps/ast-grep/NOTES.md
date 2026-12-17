# apps/ast-grep

- Upstream: https://github.com/ast-grep/ast-grep
- Releases: https://github.com/ast-grep/ast-grep/releases
- Source: GitHub's archive of the `0.51.1` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/ast-grep

## Build

The crates come from `ast-grep-0.51.1-vendor.tar.gz`, which `sources.sh`
writes with `tools/cargo-vendor.sh`. Only the `ast-grep` binary is built
and installed, as Arch does; the `sg` alias is left out (shadow's `sg`).
Arch's second package, the Python bindings (`crates/pyo3`), is not built:
nothing in the tree needs them.

## Tests

`cargo test --workspace` without the Node (`ast-grep-napi`) and Python
(`ast-grep-py`) binding crates, which link against those runtimes.

## License

ast-grep is MIT. The script installs the license files of the vendored
crates built into the binary under `usr/share/licenses/ast-grep/vendor/`.
The expression is the AND of the crates' licenses, with MIT chosen where a
crate offers it.
