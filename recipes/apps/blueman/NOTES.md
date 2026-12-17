# apps/blueman

- Upstream: https://github.com/blueman-project/blueman
- Releases: https://github.com/blueman-project/blueman/releases
- Source: the release tarball attached to the GitHub release.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/blueman

## Build

Meson (Arch runs the equivalent autotools build) with PolicyKit,
PulseAudio profile switching, the NetworkManager integration (libnm through
GObject introspection) and the Thunar send-to entry; the Cython `_blueman`
module links libbluetooth. The Caja, Nemo and Nautilus send-to extensions
are not installed: none of those file managers is in the tree. The DHCP
server configuration path is Arch's `/etc/dhcpd.conf`. `apps/glib` is in
the toolchain because Meson checks the `glib-compile-schemas` path that
`gio-2.0.pc` names.

The D-Bus system policy goes to `/usr/share/dbus-1/system.d` and the polkit
files to `/usr/share/polkit-1`. The applet's autostart entry stays in
`/etc/xdg/autostart` as preserved configuration: autostart entries are only
read from `XDG_CONFIG_DIRS`, whose default is `/etc/xdg`.

## Tests

Upstream's unittest suite (module imports, GObject helpers, D-Bus proxies,
netconf) runs against the installed package in a scratch tree, because it
needs the generated `Constants.py` and the compiled `_blueman` module.
libpulse (loaded with ctypes) and libnm's typelib are in the toolchain for
it, and python-dbusmock with dbus for the tests that start private buses.
Arch runs no tests.

Skipped: the import tests of `blueman.plugins.applet.KillSwitch` and
`blueman.plugins.mechanism.RfKill`, which raise `ImportError` when
`/dev/rfkill` is missing, as it is in the build sandbox.

## Workarounds

None.
