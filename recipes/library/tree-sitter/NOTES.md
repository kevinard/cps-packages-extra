# library/tree-sitter

- Upstream: https://github.com/tree-sitter/tree-sitter
- Releases: https://github.com/tree-sitter/tree-sitter/releases
- Source: GitHub's archive of the `v0.26.9` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/tree-sitter

## Build

Two packages, as Arch splits them:

- `library/tree-sitter`: `libtree-sitter`, its header and pkg-config
  file, built with CMake.
- `apps/tree-sitter-cli`: the `tree-sitter` CLI (Cargo, `crates/cli`, with
  its default `qjs-rt` feature: `generate` runs grammars in the bundled
  QuickJS, so Node.js is optional) and its completions.

The crates come from `tree-sitter-0.26.9-vendor.tar.gz`, which
`sources.sh` writes with `tools/cargo-vendor.sh`.

`tree-sitter-generate` turns on rquickjs's `bindgen` feature, so
`rquickjs-sys` generates its bindings with libclang at build time.
`devel/llvm` supplies Clang, and `BINDGEN_EXTRA_CLANG_ARGS` points
libclang at Clang's resource headers (`stdbool.h`), which it does not find
on its own.

## Tests

The CLI's and the library's Rust tests parse the grammar fixtures that
`cargo xtask fetch-fixtures` clones from GitHub, so they cannot run
offline. `cargo test` runs the crates that need no fixtures:
`tree-sitter-generate`, `tree-sitter-config` and `tree-sitter-loader`.
Arch runs no tests.

## License

tree-sitter is MIT. The CLI links the vendored crates statically: the
script installs their license files under
`usr/share/licenses/tree-sitter-cli/vendor/`, and the CLI's expression is
the AND of the crates' licenses, with MIT chosen where a crate offers it.
