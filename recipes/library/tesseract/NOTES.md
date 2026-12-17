# library/tesseract

- Upstream: https://github.com/tesseract-ocr/tesseract
- Releases: https://github.com/tesseract-ocr/tesseract/releases
- Source: GitHub's tag archive (releases carry no source tarball), so the
  script runs `autogen.sh`.
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/general/tesseract.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/tesseract

## Build

As Arch: the library and `tesseract`, plus the training tools (`make
training`: `text2image`, `lstmtraining` and the rest, which use ICU,
Pango and Cairo). curl and libarchive are on. The man pages need
asciidoctor, which the tree lacks, so `--disable-doc`.

The recipe publishes `library/tesseract` (`libtesseract`, headers,
`tesseract.pc`, the configs under `/usr/share/tessdata`) and
`apps/tesseract` (the programs). Language data comes from
`apps/tesseract-data-*`; the library requires `apps/tesseract-data-osd`
as Arch's package does.

## Tests

None run: `make check` needs the googletest and test-data git submodules,
which the tag archive does not contain.
