# library/libb2

- Upstream: https://blake2.net/ (repository: https://github.com/BLAKE2/libb2)
- Releases: https://github.com/BLAKE2/libb2/releases
- Source: the release tarball on GitHub, which ships a generated `configure`.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libb2

## Build

As Arch: `--enable-fat --disable-native`, so every SIMD variant is built and
the fastest is picked at run time. Qt 6 links it for its BLAKE2 hashes.

## Tests

`make check` runs the four known-answer tests.
