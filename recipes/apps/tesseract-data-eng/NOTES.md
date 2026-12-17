# apps/tesseract-data-eng

- Upstream: https://github.com/tesseract-ocr/tessdata
- Releases: https://github.com/tesseract-ocr/tessdata/tags
- Source: the individual files at the 4.1.0 tag on GitHub. The full tag
  archive is several hundred MB for over a hundred languages; the recipe
  downloads only the three it ships.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/tesseract-data

## Build

Nothing is built. The recipe publishes `apps/tesseract-data-eng`,
`apps/tesseract-data-fra` and `apps/tesseract-data-osd` (the language
models the laptop uses, plus orientation and script detection, which
`library/tesseract` requires), each a `.traineddata` file in
`/usr/share/tessdata`. The epoch is the 4.1.0 tag's commit time, as there
is no archive to take it from. Add a language with a source and a
manifest.

## Tests

None: data only.
