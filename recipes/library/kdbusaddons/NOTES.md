# library/kdbusaddons

- Upstream: https://invent.kde.org/frameworks/kdbusaddons
- Releases: https://download.kde.org/stable/frameworks/
- Source: KDE's release server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/kdbusaddons

## Build

`KDE_INSTALL_LIBDIR=lib`: ECM installs into `lib64` on a distribution it
does not recognize. Translations are built as Qt `.qm` files, so
`devel/qt6-tools` is in the toolchain. The package ships `kquitapp6`, as
Arch's does.

## Tests

`BUILD_TESTING=ON` (Arch turns it off); ctest runs offscreen on a private
session bus (`system/dbus`).
