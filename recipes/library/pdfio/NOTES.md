# library/pdfio

- Upstream: https://www.msweet.org/pdfio/ and
  https://github.com/michaelrsweet/pdfio
- Releases: https://github.com/michaelrsweet/pdfio/releases
- Source: the project's GitHub release asset.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/pdfio.html#pdfio

## Build

The Makefile installs into `BUILDROOT`, not `DESTDIR`.

## Tests

The book says pdfio has no test suite, but the source has a `make test`
target (`testttf` and `testpdfio`), and the script runs it with
`LD_LIBRARY_PATH` pointing at the build tree.
