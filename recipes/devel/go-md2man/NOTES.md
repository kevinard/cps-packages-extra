# devel/go-md2man

- Upstream: https://github.com/cpuguy83/go-md2man
- Releases: https://github.com/cpuguy83/go-md2man/releases
- Source: GitHub's archive of the `v2.0.7` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/go-md2man

Written for this tree: runc, containerd and Docker build their man pages
with it.

## Build

The modules come from `go-md2man-2.0.7-vendor.tar.gz`, which `sources.sh`
writes with `tools/go-vendor.sh`. External linking gives the binary the
GNU build ID that CPS's stripper needs. The new binary converts its own
man page.

## Tests

`go test ./...`.

## License

go-md2man is MIT; blackfriday is BSD-2-Clause and the Go standard
library, linked statically, BSD-3-Clause. The vendored modules' license
files go under `usr/share/licenses/go-md2man/vendor/`.
