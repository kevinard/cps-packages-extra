# apps/chezmoi

- Upstream: https://github.com/twpayne/chezmoi
- Releases: https://github.com/twpayne/chezmoi/releases
- Source: GitHub's archive of the `v2.74.2` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/chezmoi

## Build

The modules come from `chezmoi-2.74.2-vendor.tar.gz`, which `sources.sh` writes with `tools/go-vendor.sh`. External linking (`-linkmode=external`, as Arch builds) gives the binary the GNU build ID that CPS's stripper needs. Built as Arch does, with the `noupgrade` tag (no self-upgrade) and the version, date and `DocsDir` set with `-X`. The completions ship in the source.

## Tests

`go test ./...`, as Arch runs it; `devel/git` and `apps/zip` are in the toolchain for the tests that run them, and the sandbox allows loopback sockets for the ones that serve HTTP with `httptest`. The `issue4647` testscript is skipped: it clones a repository from github.com.

## License

chezmoi is MIT. The binary links the vendored modules and the Go standard library statically: the script installs the modules' license files under `usr/share/licenses/chezmoi/vendor/`, and the expression is the AND of their licenses and Go's BSD-3-Clause.
