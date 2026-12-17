# apps/lazygit

- Upstream: https://github.com/jesseduffield/lazygit
- Releases: https://github.com/jesseduffield/lazygit/releases
- Source: GitHub's archive of the `v0.67.0` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/lazygit

## Build

Upstream ships its modules in `vendor/`. Built as Arch does: the version, commit and date (from `SOURCE_DATE_EPOCH`) are set with `-X`, `buildSource=binaryRelease`. `README.md` goes to `/usr/share/doc/lazygit` and `docs/*.md` to its `docs/` subdirectory, since `docs/` has its own `README.md` (an index with relative links). External linking (`-linkmode=external`, as Arch builds) gives the binary the GNU build ID that CPS's stripper needs.

## Tests

`go test ./pkg/... ./cmd/...` runs the unit tests; `devel/git` is in the toolchain for the ones that run git, and the sandbox allows loopback sockets for the ones that serve HTTP with `httptest`. The integration tests in `pkg/integration` run through their own runner (`go run cmd/integration_test`), which needs a terminal, and are not run; Arch runs no tests.

## License

lazygit is MIT. The binary links the vendored modules and the Go standard library statically: the script installs the modules' license files under `usr/share/licenses/lazygit/vendor/`, and the expression is the AND of their licenses and Go's BSD-3-Clause.
