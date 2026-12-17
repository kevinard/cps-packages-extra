# library/gnome-desktop-4

- Upstream: https://gitlab.gnome.org/GNOME/gnome-desktop
- Releases: https://download.gnome.org/sources/gnome-desktop/
- Source: GNOME's release server (the tarball includes the qrcodegen
  subproject Arch fetches separately).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/gnome-desktop

## Build

The GTK 4 libraries only (`libgnome-desktop-4`, `libgnome-bg-4`,
`libgnome-rr-4`, `libgnome-qr-4`, `libgnome-qr-gtk-4`), which is what the
laptop runs: `-D legacy_library=false` drops `libgnome-desktop-3`, so
Arch's `gnome-desktop-common` files go into this one package. The desktop
help documents need yelp-tools, which the tree does not have
(`-D desktop_docs=false`); `-D debug_tools=false` as Arch. With both off
nothing is installed in `/usr/libexec` or `/usr/share/gnome` (51.0 no
longer ships `gnome-version.xml`), so the template has no rules for them.

The thumbnailer sandbox runs bubblewrap with a seccomp filter, so the
package requires `system/bubblewrap`; the keyboard and language APIs read
xkeyboard-config and iso-codes.

## Tests

`meson test` runs inside `dbus-run-session`. Arch runs it under Xvfb; the
suite does not open a display here.
