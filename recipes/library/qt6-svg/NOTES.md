# library/qt6-svg

- Upstream: https://www.qt.io/ (repository: https://code.qt.io/qt/qtsvg)
- Releases: https://download.qt.io/official_releases/qt/
- Source: the Qt Company's release server, the module's submodule tarball.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/qt6-svg

## Build

Default options, as Arch.

Module builds take the install layout from `library/qt6-base` (Arch's:
`/usr/lib/qt6`, `/usr/include/qt6`, `/usr/share/qt6`). Build tools and
qmake/CMake support files are in the `devel` facet.

## Tests

ctest runs the module tests offscreen, with a font in the toolchain.
The `module_includes` test configures a separate CMake project against the
build tree, passing on this build's toolchain file; Qt's module config finds
Qt6 only through `NO_DEFAULT_PATH` lookups rooted there. The script therefore
configures with Qt's `qt.toolchain.cmake`, as `qt-cmake` does.
