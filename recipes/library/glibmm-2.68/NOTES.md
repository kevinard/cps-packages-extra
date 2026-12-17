# library/glibmm-2.68

- Upstream: https://gitlab.gnome.org/GNOME/glibmm
- Releases: https://download.gnome.org/sources/glibmm/
- Source: the project's release server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/glibmm-2.68

The `glibmm-2.68` API (series 2.68 and later, here 2.90) on
libsigc++ 3 (`library/libsigc3`). `library/glibmm` is the older
`glibmm-2.4` API on libsigc++ 2; both install side by side.

## Build

Built from the release tarball, which carries the generated sources, so
maintainer mode (mm-common, Arch's `-D maintainer-mode=true`) and the
Doxygen reference are off.

`gmmproc` and its Perl modules in `usr/lib/glibmm-2.68/proc` are
developer tools for the other bindings' maintainer mode; like
`library/glibmm`, the package does not require Perl for them.

## Tests

`meson test` runs, except `giomm_tls_client`, which a `sed` removes from
`tests/meson.build`: it connects to www.gnome.org. The toolchain requests
`apps/glib-networking` and GnuTLS for the other GIO TLS tests.
