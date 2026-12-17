# library/pangomm

- Upstream: https://gitlab.gnome.org/GNOME/pangomm
- Releases: https://download.gnome.org/sources/pangomm/
- Source: the project's release server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/pangomm

The `pangomm-1.4` API on glibmm-2.4 and cairomm-1.0, used by gtkmm 3.
`library/pangomm-2.48` is the API for gtkmm 4.

## Build

Built from the release tarball, which carries the generated sources, so
maintainer mode (mm-common, Arch's `-D maintainer-mode=true`) and the
Doxygen reference are off.

## Tests

`meson test` runs; upstream defines no tests.
