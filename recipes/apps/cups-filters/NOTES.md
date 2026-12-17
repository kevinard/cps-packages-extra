# apps/cups-filters

- Upstream: https://github.com/OpenPrinting/cups-filters
- Releases: https://github.com/OpenPrinting/cups-filters/releases
- Source: the project's GitHub release asset.
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/pst/cups-filters.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/cups-filters

## Patches

- `0001-fix-build-with-gcc-15.patch`: upstream commit 44f59a1 (after
  2.0.1) gives foomatic-rip's `start_process()` a full prototype, which
  GCC 15's C23 default requires. Arch carries it.

## Build

Configured as Arch does: individual filters rather than the universal
one. The mutool filters are off (as in `library/libcupsfilters` and
`library/libppd`), so `apps/mupdf` is not needed; Ghostscript is the
renderer, and the package requires `apps/ghostscript` (Arch only
recommends it). It requires `system/cups`, whose scheduler runs the
filters; `system/cups` does not require this package back.

## Tests

`make check` builds the test programs; upstream lists no runnable tests in
2.0.1 (`filter/test.sh` is commented out).
