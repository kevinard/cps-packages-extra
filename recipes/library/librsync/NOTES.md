# library/librsync

- Upstream: https://github.com/librsync/librsync
- Releases: https://github.com/librsync/librsync/releases
- Source: GitHub's tag archive, as Arch uses.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/librsync

## Build

The recipe builds the shared library and the `rdiff` tool. It uses
`library/libb2` for BLAKE2.

## Tests

CTest runs the upstream library and `rdiff` suites, including signature
generation and applying deltas to reconstruct files. The mutation test
uses `which` to find Perl.
