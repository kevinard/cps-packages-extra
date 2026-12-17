# apps/docker-compose

- Upstream: https://github.com/docker/compose
- Releases: https://github.com/docker/compose/releases
- Source: GitHub's archive of the `v5.8.1` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/docker-compose

## Build

The modules come from `docker-compose-5.8.1-vendor.tar.gz`, which
`sources.sh` writes with `tools/go-vendor.sh`. `go build` runs the
Makefile's build command directly (its output directory is `$DESTDIR`),
with its default `e2e` tag and the version it reads from git. External
linking gives the binary the GNU build ID CPS's stripper needs. As in
Arch, the plugin goes to `/usr/lib/docker/cli-plugins` with a
`/usr/bin/docker-compose` link for standalone use.

## Tests

`go test` over every package but the end-to-end tests, as the
Dockerfile's test stage does. The sandbox allows loopback sockets for the
tests that serve HTTP with `httptest`.

## License

Compose is Apache-2.0. Go links the vendored modules statically: the
script installs their license files under
`usr/share/licenses/docker-compose/vendor/`, and the expression adds their
licenses.
