# library/xfconf

- Upstream: https://gitlab.xfce.org/xfce/xfconf
- Releases: https://archive.xfce.org/src/xfce/xfconf/
- Source: the release tarball from archive.xfce.org.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/xfconf

## Build

Autotools with GObject introspection, Vala bindings and the GSettings
backend module, as Arch; the gtk-doc HTML from the tarball is installed.
Two packages: `library/xfconf` (libxfconf, the `xfconfd` daemon it talks to,
its D-Bus and systemd user services, the GIO module) and `apps/xfconf`
(`xfconf-query` and its bash completion). The license directory of
`apps/xfconf` is `xfconf-query` so it does not collide with the library's.

## Tests

`make check` runs the ABI check and the property tests. The tests start the
built `xfconfd` on a private session bus (`dbus-run-session`, so
`system/dbus` is in the toolchain) with a scratch `HOME`.

## Workarounds

None.
