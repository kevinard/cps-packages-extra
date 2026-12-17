# apps/cliphist

- Upstream: https://github.com/sentriz/cliphist
- Releases: https://github.com/sentriz/cliphist/releases
- Source: GitHub's archive of the `v0.7.0` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/cliphist

## Build

The modules come from `cliphist-0.7.0-vendor.tar.gz`, which `sources.sh` writes with `tools/go-vendor.sh`. External linking (`-linkmode=external`, as Arch builds) gives the binary the GNU build ID that CPS's stripper needs. The user unit `cliphist.service` comes from `contrib/`; the other `contrib/` scripts (rofi, fzf pickers) are not installed, as in Arch.

## Tests

`go test ./...` runs the testscript suite.

## License

cliphist is GPL-3.0-only. The binary links the vendored modules and the Go standard library statically: the script installs the modules' license files under `usr/share/licenses/cliphist/vendor/`, and the expression is the AND of their licenses and Go's BSD-3-Clause.
