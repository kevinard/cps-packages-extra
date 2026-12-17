# library/libsigc3

- Upstream: https://libsigcplusplus.github.io/libsigcplusplus/ and
  https://github.com/libsigcplusplus/libsigcplusplus
- Releases: https://download.gnome.org/sources/libsigc++/
- Source: GNOME's release server.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/libsigc3.html

libsigc++ 3.x. The tree has both ABIs: `library/libsigc2` (libsigc++
2.x) and `library/libsigc3` (libsigc++ 3.x).

## Build

The script removes `'system',` from `meson.build` before configuring;
the reason is not recorded. It then makes every installed directory mode
755; the reason is not recorded either.

## Tests

`ninja test` runs.
