# apps/dunst

- Upstream: https://github.com/dunst-project/dunst
- Releases: https://github.com/dunst-project/dunst/releases
- Source: GitHub's archive of the tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/dunst

## Build

Upstream's Makefile with both the Wayland and the X11 backends and
`dunstify` (libnotify), as Arch. `SYSCONFDIR=/etc/xdg`, upstream's
recommended value for a `/usr` install, is where dunst looks for a
system `dunstrc` when `XDG_CONFIG_DIRS` is unset. The default `dunstrc`
only restates the built-in defaults, which dunst uses when no file
exists, so it goes to `/usr/share/doc/dunst` instead of `/etc` (Arch
installs it as `/etc/dunst/dunstrc`). `SYSTEMD=1` installs the
`dunst.service` user unit without probing `systemd.pc`; the D-Bus
activation file is installed as well. `devel/perl` provides `pod2man`
for the man pages.

## Tests

`make test` runs the unit tests in `test/`. gdk-pixbuf identifies their
icons through the shared-mime-info database, which a trigger builds on
installed systems; toolchains run no triggers, so the script builds a
private copy and points `XDG_DATA_DIRS` at it.
The D-Bus suite starts its own bus with GTestDBus, which runs `dbus-daemon`
(`system/dbus`).

## Wayland-only

Built Wayland-only (`WAYLAND=1 X11=0`); dropped X11 client libraries.
