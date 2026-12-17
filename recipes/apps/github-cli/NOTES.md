# apps/github-cli

- Upstream: https://github.com/cli/cli
- Releases: https://github.com/cli/cli/releases
- Source: GitHub's archive of the `v2.106.0` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/github-cli

## Build

The modules come from `github-cli-2.106.0-vendor.tar.gz`, which
`sources.sh` writes with `tools/go-vendor.sh`. As in Arch: `make bin/gh
manpages completions` with the `noupdateable` tag (no self-update
notices) and `0001-disable-telemetry.patch` (Arch's), which turns
telemetry off by default. External linking gives the binary the GNU build
ID CPS's stripper needs. `mailcap` is a runtime dependency, as in Arch.

## Tests

`go test ./...`, as `make test` does, without the files Arch removes:

- `pkg/cmd/auth/login/login_test.go` needs a terminal.
- `pkg/cmd/search/shared/shared_test.go` and
  `internal/codespaces/rpc/invoker_test.go` start third-party server
  processes.

The sandbox allows loopback sockets for the tests that serve HTTP with
`httptest`, and `system/tzdata` is in the toolchain for the ones that
load time zones.

## Workarounds

- `0001-disable-telemetry.patch`: Arch's; not upstream.

## License

gh is MIT. Go links the vendored modules statically: the script installs
their license files under `usr/share/licenses/github-cli/vendor/`, and the
expression adds their licenses. `go-digest`'s `LICENSE.docs` covers
documentation that is not installed.
