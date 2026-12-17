# library/libxfce4ui

- Upstream: https://gitlab.xfce.org/xfce/libxfce4ui
- Releases: https://archive.xfce.org/src/xfce/libxfce4ui/
- Source: the release tarball from archive.xfce.org.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libxfce4ui

## Build

Autotools with X11 and Wayland, session management (libSM),
startup-notification, epoxy, GUdev, GObject introspection and Vala, as Arch.
Dropped: libgtop (not in the tree; `xfce4-about` shows no system details)
and the glade catalog. The gtk-doc HTML from the tarball is installed.

The default keyboard shortcuts go to
`/etc/xdg/xfce4/xfconf/xfce-perchannel-xml/` as preserved configuration:
xfconf finds defaults only through `XDG_CONFIG_DIRS`, whose default is
`/etc/xdg`. Two packages: `library/libxfce4ui` (libxfce4ui-2,
libxfce4kbd-private-3, icons, shortcuts) and `apps/libxfce4ui-tools`
(`xfce4-about`).

## Tests

`make check` runs the ABI checks of both libraries. `--enable-tests` only
builds `test-ui`, an interactive program, so it stays off.

## Workarounds

None.

## Wayland-only

Built Wayland-only (`--disable-x11 --enable-wayland`); dropped X11, ICE, SM, and startup-notification.
