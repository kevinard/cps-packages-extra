# library/ghostscript

- Upstream: https://www.ghostscript.com/ (repository: https://git.ghostscript.com/?p=ghostpdl.git)
- Releases: https://github.com/ArtifexSoftware/ghostpdl-downloads/releases
- Source: Artifex's GitHub release asset, where ghostscript.com links.
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/pst/gs.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/ghostscript

## Build

Configured as Arch does: all drivers, X11 devices, IJS, JBIG2, OpenJPEG,
system libtiff, libpaper, fontconfig and freetype, CUPS (the `cups` and
`urf` devices), unversioned resource paths, and resources read from
`/usr/share/ghostscript` instead of compiled in. The bundled brotli,
freetype, IJS, jbig2dec, libjpeg, lcms2mt, libpng, OpenJPEG, libtiff and
zlib are deleted so the system copies are used (Arch keeps the bundled
brotli and freetype). The bundled tesseract and leptonica are deleted too,
which leaves out the OCR devices, as on Arch. The GTK viewer (`gsx`) is
not built.

Only the shared build is made (`make so`); `gsc` is installed as `gs`,
with a `ghostscript` link. `lprsetup.sh` and `unix-lpr.sh` (lpd setup
examples) are removed, as on Arch.

The recipe publishes `library/ghostscript` (`libgs`, headers, and the
`/usr/share/ghostscript` resources libgs reads at run time) and
`apps/ghostscript` (`gs` and the `ps2pdf`-style scripts, man pages, HTML
docs).

Arch's Debian patch `2010_add_build_timestamp_setting.patch` (makes gs
use `SOURCE_DATE_EPOCH` for document dates at run time) is not applied,
and Arch's removal of `Resource/CMap` in favour of poppler-data links is
not done.

## Tests

None: the tarball has no test suite (`make check` only builds).
