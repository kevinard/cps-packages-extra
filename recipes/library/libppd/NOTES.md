# library/libppd

- Upstream: https://github.com/OpenPrinting/libppd
- Releases: https://github.com/OpenPrinting/libppd/releases
- Source: the project's GitHub release asset.
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/pst/cups-filters.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libppd

## Build

Configured as Arch does, with the mutool filters off and the optional
`ppdc` utilities not built. `configure` looks for `gs`, `pdftops` and
`pdftocairo`, hence `apps/ghostscript` and `apps/poppler` in the
toolchain. The package holds the library, headers and the `ppdc`
definition files in `/usr/share/ppdc`.

## Tests

`make check` runs `testppd`.
