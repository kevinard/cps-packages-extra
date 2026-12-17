# apps/nwg-look

- Upstream: https://github.com/nwg-piotr/nwg-look
- Releases: https://github.com/nwg-piotr/nwg-look/releases
- Source: GitHub's archive of the `v1.2.1` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/nwg-look

## Build

The modules come from `nwg-look-1.2.1-vendor.tar.gz`, which `sources.sh` writes with `tools/go-vendor.sh`. External linking (`-linkmode=external`, as Arch builds) gives the binary the GNU build ID that CPS's stripper needs. gotk3 links GTK 3 through cgo. `make install` installs the binary, the Glade UI, translations, desktop file and icon. The package requires `apps/xcur2png`, which it runs to export cursor themes.

## Tests

`go test ./...` (nwg-look has no test files; the command checks that the packages build).

## License

nwg-look is MIT. The binary links the vendored modules and the Go standard library statically: the script installs the modules' license files under `usr/share/licenses/nwg-look/vendor/`, and the expression is the AND of their licenses and Go's BSD-3-Clause.
