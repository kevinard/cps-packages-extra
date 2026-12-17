# library/qt5-wayland

- Upstream: https://www.qt.io/
- Releases: https://download.qt.io/archive/qt/5.15/
- Source: the Qt Company's 5.15.19 open-source submodule tarball.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/qt5-wayland

## Build

Arch builds Qt 5 from KDE's Qt 5 patch collection (invent.kde.org/qt/qt,
`5.15.19+kde`); this tree uses the Qt Company's own 5.15.19 release, which
has a tarball. A plain qmake build, as Arch does.

## Tests

The client tests run against the mock compositor built into each test.
The compositor tests are not run.

The tests build against the installed `/usr/share/wayland/wayland.xml`
(from `library/wayland`) instead of the bundled copy, after the library is
built. The mock compositors link protocol code generated from that XML, and
its interface symbols override libwayland's own. The bundled `wl_shm` is
version 1 while libwayland-server's `wl_display_init_shm` creates version 2,
so in the old mock compositor (`shared_old`) the global fails
("implemented version for 'wl_shm' higher than interface version") and the
client crashes for lack of `wl_shm` (`tst_client`, `tst_xdgshellv6`).

The toolchain adds
`system/xkeyboard-config` (Qt builds a keymap for the mock seat; without
it the keyboard tests get no key events), `system/dbus` for
`dbus-run-session` (`tst_inputcontext` loads the ibus plugin, which talks
to the session bus), and `apps/adwaita-cursors` with
`XCURSOR_THEME=Adwaita`, whose animated wait cursor
`tst_seatv4::animatedCursor` needs.

The "TESTRUNNER: command not found" line is harmless: `client.pro`
overrides `check.commands` with `$(TESTRUNNER)`, which reaches the
generated bash wrapper as a command substitution that runs nothing.
