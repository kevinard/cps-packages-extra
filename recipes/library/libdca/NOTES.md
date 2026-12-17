# library/libdca

- Upstream: https://code.videolan.org/videolan/libdca
- Releases: https://download.videolan.org/pub/videolan/libdca/
- Source: VideoLAN's release server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libdca

## Build

The release tarball carries no `configure`, so the recipe runs
`autoreconf -fi` (`build/autotools`), as Arch does. The script drops the
install hook that links `libdts.a` to the static library, which
`--disable-static` does not build (Arch makes the same edit).

`library/libdca` holds the library, `dca.h`/`dts.h` and both pkg-config
files; `apps/libdca-tools` holds `dcadec`, `extract_dca`, their `dts*`
compatibility wrapper scripts and man pages.

## Tests

`make check` runs; both of its tests skip because the regression vectors
are not distributed.
