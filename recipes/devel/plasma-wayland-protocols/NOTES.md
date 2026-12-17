# devel/plasma-wayland-protocols

- Upstream: https://invent.kde.org/libraries/plasma-wayland-protocols
- Releases: https://download.kde.org/stable/plasma-wayland-protocols/
- Source: KDE's release server.

## Build

Not in any group's list: `library/kguiaddons` requires it for its Wayland
support (`WITH_WAYLAND`). XML protocol files and a CMake config only.
The toolchain has `library/qt6-base`: ECM's `KDEInstallDirs6` runs
`qtpaths` to find Qt's prefix, even for a project with no Qt code.

## Tests

ctest runs `wayland-scanner --strict` over every protocol and compiles the
generated code.
