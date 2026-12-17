# library/liblqr

- Upstream: https://liblqr.wikidot.com/ (repository: https://github.com/carlobaldassi/liblqr)
- Releases: https://github.com/carlobaldassi/liblqr/tags
- Source: GitHub's tag archive (upstream publishes no release tarball).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/liblqr

## Build

`./configure` with `-std=gnu17`, as Arch does: the sources predate C23,
which GCC uses by default. The archive ships a generated `configure`.

## Tests

None: the package has no test suite.
