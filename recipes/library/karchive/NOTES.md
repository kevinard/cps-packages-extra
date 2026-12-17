# library/karchive

- Upstream: https://invent.kde.org/frameworks/karchive
- Releases: https://download.kde.org/stable/frameworks/
- Source: KDE's release server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/karchive

## Build

`KDE_INSTALL_LIBDIR=lib`: ECM installs into `lib64` on a distribution it
does not recognize. Translations are built as Qt `.qm` files, so
`devel/qt6-tools` is in the toolchain. With bzip2, xz, zstd and OpenSSL (for encrypted 7z), as Arch.

## Tests

`BUILD_TESTING=ON` (Arch turns it off); ctest runs offscreen on a private
session bus (`system/dbus`).
