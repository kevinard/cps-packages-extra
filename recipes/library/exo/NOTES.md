# library/exo

- Upstream: https://gitlab.xfce.org/xfce/exo
- Releases: https://archive.xfce.org/src/xfce/exo/
- Source: the release tarball from archive.xfce.org.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/exo

## Build

Autotools, as Arch; the gtk-doc HTML from the tarball is installed. Two
packages: `library/exo` (libexo-2, LGPL) and `apps/exo` (`exo-open`,
`exo-desktop-item-edit` and the `exo-open(1)` man page, GPL). The license directory of `apps/exo` is
`exo-tools` so it does not collide with the library's.

## Tests

`make check` runs the ABI check and `test-exo-noop` / `test-exo-string`;
`test-exo-icon-chooser-dialog` is interactive and only built.

## Workarounds

None.
