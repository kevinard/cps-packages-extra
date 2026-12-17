# library/atkmm

- Upstream: https://gitlab.gnome.org/GNOME/atkmm
- Releases: https://download.gnome.org/sources/atkmm/
- Source: the project's release server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/atkmm

The `atkmm-1.6` API on glibmm-2.4, used by gtkmm 3. ATK itself is part
of `library/at-spi2-core`. Arch's atkmm-2.36 (for gtkmm 4) is not
needed: gtkmm 4 has no ATK API.

## Build

Built from the release tarball, which carries the generated sources, so
maintainer mode (mm-common, Arch's `-D maintainer-mode=true`) and the
Doxygen reference are off.

## Tests

`meson test` runs; upstream defines no tests.
