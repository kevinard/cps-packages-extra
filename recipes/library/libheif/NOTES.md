# library/libheif

- Upstream: https://github.com/strukturag/libheif
- Releases: https://github.com/strukturag/libheif/releases
- Source: the release tarball on GitHub.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libheif

## Build

Codecs: libde265 for HEVC decoding, x265 and x264 encoding,
aom, dav1d, rav1e and SVT-AV1 for AV1, the OpenJPH HTJ2K encoder. All are
built into the library (`WITH_*_PLUGIN=OFF`) instead of Arch's plugins:
CPS generates the library dependencies either way, and one package is
simpler. Left out against Arch:

- the FFmpeg hardware decoder plugin: FFmpeg is not published yet; add
  `library/ffmpeg` and `-DWITH_FFMPEG_DECODER=ON` once it is.
- OpenH264 (not packaged) and OpenJPEG (`openjpeg2` belongs to another
  group and is not published yet); add `library/openjpeg2` and
  `-DWITH_OpenJPEG_DECODER=ON` once it is.
- the gdk-pixbuf loader and `heif-thumbnailer`, as Arch; `heif-view`,
  which needs SDL2.

The toolchain requests `apps/aom` as well as `library/aom`: libaom's
`AOMTargets.cmake` (in `library/aom`) imports the `aomenc` and `aomdec`
executables, and CMake refuses the package when they are missing.

The recipe publishes `library/libheif` and `apps/libheif-tools`
(`heif-dec`, `heif-enc`, `heif-info` and the rest, with man pages; MIT,
see `COPYING.examples`).

## Tests

`ctest` runs the Catch2 suite in `tests/`. Arch runs none.
