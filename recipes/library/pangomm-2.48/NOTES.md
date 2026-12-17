# library/pangomm-2.48

- Upstream: https://gitlab.gnome.org/GNOME/pangomm
- Releases: https://download.gnome.org/sources/pangomm/
- Source: the project's release server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/pangomm-2.48

The `pangomm-2.48` API (series 2.48 and later, here 2.58) on glibmm-2.68
and cairomm-1.16, used by gtkmm 4. `library/pangomm` is the API for gtkmm 3.

## Build

Built from the release tarball, which carries the generated sources, so
maintainer mode (mm-common, Arch's `-D maintainer-mode=true`) and the
Doxygen reference are off.

## Tests

`meson test` runs; upstream defines no tests.
