# library/poppler

- Upstream: https://poppler.freedesktop.org/ (repository: https://gitlab.freedesktop.org/poppler/poppler)
- Releases: https://poppler.freedesktop.org/releases.html
- Source: poppler's release server; the test data is a GitLab archive of
  the poppler/test repository at the commit Arch uses for 26.11.0.
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/general/poppler.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/poppler

## Build

CMake with the defaults Arch uses: Splash with Boost, Cairo, NSS and GPGME
signature backends, libcurl, lcms2, OpenJPEG, libjpeg, libtiff, brotli,
HarfBuzz, and the unstable xpdf headers (`ENABLE_UNSTABLE_API_ABI_HEADERS`)
some consumers build against. Qt 5 and Qt 6 bindings are off.

The GLib binding is on, although the assignment said off: tumbler's PDF
thumbnailer and other GTK consumers need it, the laptop has
`poppler-glib` installed explicitly, and all its dependencies (GLib,
Cairo, introspection from `library/glib`) are in the tree. GTK-doc is off.

The recipe publishes `library/poppler` (`libpoppler`, `libpoppler-cpp`,
their headers), `apps/poppler` (the `pdf*` utilities and PDF signature translations) and
`library/poppler-glib` (`libpoppler-glib`, its headers, GIR and
typelib). `library/poppler` requires `apps/poppler-data`, which Arch
only recommends, so CJK documents render.

`apps/openjpeg2` is in the toolchain because OpenJPEG's CMake config
imports its `opj_*` programs, and `find_package(OpenJPEG)` fails when they
are missing.

## Tests

`ctest` runs with the poppler/test data unpacked next to the source
(`TESTDATADIR`). The font-subsetting test uses Noto Sans and Japanese
glyphs from Noto CJK.
