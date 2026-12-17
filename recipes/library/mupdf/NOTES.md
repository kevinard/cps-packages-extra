# library/mupdf

- Upstream: https://mupdf.com/ (repository: https://git.ghostscript.com/?p=mupdf.git)
- Releases: https://mupdf.com/releases
- Source: the source tarball from mupdf.com, which includes the third-party
  submodules.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/mupdf

## Build

Upstream's Makefile with `shared=yes USE_SYSTEM_LIBS=yes`, building the
library and the command-line tools only: no X11 or OpenGL viewer, no C++
or Python bindings, no barcode support. The bundled brotli, curl,
freeglut, freetype, gumbo, harfbuzz, jbig2dec, leptonica, libjpeg,
OpenJPEG, tesseract, zint, zlib and zxing-cpp are deleted so the system
copies are used; OCR is on (`USE_TESSERACT=yes`), as on Arch. Artifex's
lcms2 fork, MuJS (no debundling switch), cmark-gfm and extract stay
bundled, also as on Arch. `devel/python` runs `scripts/cmapdump.py`.

Upstream installs no pkg-config file; `mupdf.pc` (from Arch's) is added
so zathura-pdf-mupdf finds the library through pkg-config without Arch's
`0001-Remove-mupdf-linking-detection.patch`.

The recipe publishes `library/mupdf` (`libmupdf.so.28.7`, headers,
`mupdf.pc`) and `apps/mupdf` (`mutool`, `muraster`, `mutool.1`), Arch's
`libmupdf` and `mupdf-tools`.

## Tests

None: the source tarball has no test suite.
