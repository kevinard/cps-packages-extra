# library/glibmm

- Upstream: https://gitlab.gnome.org/GNOME/glibmm
- Releases: https://download.gnome.org/sources/glibmm/
- Source: GNOME's release server.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/glibmm.html#glibmm

This is the 2.66 series, the `glibmm-2.4` API built on libsigc++ 2
(`library/libsigc2`).

## Build

canopa-linux's script sourced a helper that existed only in its VM and
pinned no source, so the recipe was rewritten from the book's steps with
the tarball pinned.

## Tests

`ninja test` runs the upstream suite, except `giomm_tls_client`, which a
`sed` removes from `tests/meson.build`: it resolves and connects to
www.gnome.org, which the offline build cannot reach. The toolchain
requests `apps/glib-networking` and GnuTLS for the other GIO TLS tests.
