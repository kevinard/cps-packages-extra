# library/kguiaddons

- Upstream: https://invent.kde.org/frameworks/kguiaddons
- Releases: https://download.kde.org/stable/frameworks/
- Source: KDE's release server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/kguiaddons

## Build

`KDE_INSTALL_LIBDIR=lib`: ECM installs into `lib64` on a distribution it
does not recognize. Translations are built as Qt `.qm` files, so
`devel/qt6-tools` is in the toolchain. With Wayland (`devel/plasma-wayland-protocols`, which this group added)
and X11; without the Python bindings (no PySide6 in the tree). The
`kde-geo-uri-handler` program and its `.desktop` files go to
`apps/kguiaddons`.

## Tests

`BUILD_TESTING=ON` (Arch turns it off); ctest runs offscreen on a private
session bus (`system/dbus`).
