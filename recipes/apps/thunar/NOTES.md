# apps/thunar

- Upstream: https://gitlab.xfce.org/xfce/thunar
- Releases: https://archive.xfce.org/src/xfce/thunar/
- Source: the release tarball from archive.xfce.org.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/thunar

## Build

Autotools with GIO-Unix, GUdev, libnotify, libexif (properties page) and
PCRE2 (bulk renamer), GObject introspection and the APR, SBR, UCA,
wallpaper and send-to-email plugins, as Arch. Dropped: the trash panel
applet (thunar-tpa), because xfce4-panel is not in the tree. The gtk-doc
HTML from the tarball is installed.

The custom actions default `uca.xml` stays in `/etc/xdg/Thunar` as preserved
configuration: Thunar finds it through `XDG_CONFIG_DIRS`, whose default is
`/etc/xdg`. Two packages: `apps/thunar` and `library/thunarx` (the
extension library that plugins such as thunar-archive-plugin link).

## Tests

`make check` runs the libthunarx ABI check, the only suite.

## Workarounds

None.
