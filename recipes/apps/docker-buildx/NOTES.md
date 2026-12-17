# apps/docker-buildx

- Upstream: https://github.com/docker/buildx
- Releases: https://github.com/docker/buildx/releases
- Source: GitHub's archive of the `v0.39.1` tag, which vendors its modules.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/docker-buildx

## Build

`go build` as the Dockerfile's `buildx-build` stage runs it, with the
version and revision it would read from git (the tag and its commit),
without `-s -w`. External linking gives the binary the GNU build ID CPS's
stripper needs. The plugin goes to `/usr/lib/docker/cli-plugins`, as in
Arch.

## Tests

`go test` over every package but `tests/`, the integration tests, which
need a Docker daemon and BuildKit. `devel/git` is in the toolchain for the
tests that run git, and the sandbox allows loopback sockets for the ones
that serve HTTP with `httptest`.
`TestGitRemoteURL/single_tracking_branch` and `fork_tracking_branch` are
skipped: they fetch from github.com.

## License

Buildx is Apache-2.0. Go links the vendored modules statically: the
script installs their license files under
`usr/share/licenses/docker-buildx/vendor/`, and the expression adds their
licenses. `go-digest`'s `LICENSE.docs` covers documentation that is not
installed.
