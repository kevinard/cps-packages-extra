# library/libcupsfilters

- Upstream: https://github.com/OpenPrinting/libcupsfilters
- Releases: https://github.com/OpenPrinting/libcupsfilters/releases
- Source: the project's GitHub release asset.
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/pst/cups-filters.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libcupsfilters

## Build

Arch builds a master snapshot 108 commits after 2.2.1; this recipe uses
the 2.2.1 release, which already uses PDFio instead of QPDF. Configured as
Arch does, with the mutool filters off. `configure` looks for the `gs`
and `pdftoppm` programs, hence `apps/ghostscript` and `apps/poppler` in
the toolchain; the package requires `apps/poppler` for `pdftoppm`, as Arch
does. Ghostscript is used when present (`apps/cups-filters` requires it).

The package holds the library, headers, and the banners, charsets and
test pages under `/usr/share/cups`.

## Tests

`make check` runs the dithering, PDF, analysis and PostScript tests and
the filter scripts. They need `DejaVuSans.ttf`, hence `apps/dejavu-fonts`.

`test-pclm-overflow.sh` and `test-pdftoraster-copy-height.sh` build small
programs with `-fsanitize=address`. LeakSanitizer stops the world with
ptrace, which the build sandbox denies, so it aborts every such program at
exit; `make check` runs with `ASAN_OPTIONS=detect_leaks=0`, and the
address checks those tests are about still run. (The PCLm harness sets
`detect_leaks=0` itself; its PWG generator and the other test's probe did
not.)
