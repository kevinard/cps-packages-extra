# library/qoi

- Upstream: https://github.com/phoboslab/qoi
- Releases: none; upstream has no tags. The recipe follows Arch's
  snapshot, `r350.4461cc3` (commit 4461cc37, 2025-05-09).
- Source: GitHub's archive of that commit.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/qoi

## Build

Installs the single header `qoi.h`, as Arch does. The package version is
`0.0.350` (the commit count Arch uses) because upstream has no version.

## Tests

None: upstream's test programs need stb_image and a corpus of images.
