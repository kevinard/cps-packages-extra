# library/libmodplug

- Upstream: https://github.com/Konstanty/libmodplug
- Releases: https://github.com/Konstanty/libmodplug/tags
- Source: GitHub's archive of the `v0.8.9.2` tag (no release tarball is
  published), so `autoreconf` generates `configure`.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libmodplug

## Patches

- `0001-no-fast-math.patch`: drops `-ffast-math` from the library's
  CXXFLAGS (Arch FS#76950). Arch's patch, regenerated for 0.8.9.2; not
  upstream.

## Build

`--disable-static`. libmodplug is public domain (`COPYING`).

## Tests

Upstream has no test suite; `make check` only checks that the build is
complete.
