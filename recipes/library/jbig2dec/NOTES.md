# library/jbig2dec

- Upstream: https://jbig2dec.com/ (repository: https://github.com/ArtifexSoftware/jbig2dec)
- Releases: https://github.com/ArtifexSoftware/jbig2dec/releases
- Source: the project's GitHub release asset.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/jbig2dec

## Build

Plain `./configure --disable-static`. Arch builds a git commit past 0.20
that only touches the build files; this recipe uses the 0.20 release. The
recipe publishes `library/jbig2dec` (`libjbig2dec`, headers) and
`apps/jbig2dec` (the `jbig2dec` tool, with PNG output through libpng).

## Tests

`make check` runs the SHA-1, Huffman and arithmetic decoder unit tests and
`test_jbig2dec.py`, whose known-file cases need the UBC test streams and
are skipped when the files are absent (they are not distributed). The
script's shebang is changed from `python` to `python3`.
