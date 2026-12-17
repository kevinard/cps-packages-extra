# library/libraw

- Upstream: https://www.libraw.org/
- Releases: https://www.libraw.org/download
- Source: LibRaw's download directory.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/libraw.html

Version 0.22.3 comes from the BLFS development book (see
docs/blfs-migration.md); canopa-linux built 0.22.2.

## Build

JPEG, JasPer and Little CMS support are enabled, as the book does. The
recipe publishes `library/libraw` (the libraries, headers and
documentation) and `apps/libraw-tools` (the sample programs such as
`dcraw_emu` and `raw-identify`).

## Tests

None run: the package has no test suite.
