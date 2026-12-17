# apps/xcur2png

- Upstream: https://github.com/eworm-de/xcur2png
- Releases: https://github.com/eworm-de/xcur2png/releases
- Source: the release tarball on GitHub.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/xcur2png

## Patches

Arch's two patches, with headers added:

- `0001-fix-wrong-math.patch`: divides by 255, not 256, when
  un-premultiplying alpha.
- `0002-fix-gcc-14-build.patch`: `extern dry_run` lacks a type, which
  GCC 14 rejects.

## Tests

None: there is no test suite.
