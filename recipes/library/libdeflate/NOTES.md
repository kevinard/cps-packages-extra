# library/libdeflate

- Upstream: https://github.com/ebiggers/libdeflate
- Releases: https://github.com/ebiggers/libdeflate/releases
- Source: GitHub's archive of the `v1.26` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libdeflate

## Build

CMake as Arch does: shared library only, tests on. The recipe publishes
`library/libdeflate` and `apps/libdeflate-tools` (`libdeflate-gzip` and
its `libdeflate-gunzip` link).

## Tests

`ctest` runs the whole suite; the zlib comparison tests link
`library/zlib`. Nothing is skipped.
