# library/qt6-5compat

- Upstream: https://www.qt.io/ (repository: https://code.qt.io/qt/qt5compat)
- Releases: https://download.qt.io/official_releases/qt/
- Source: the Qt Company's release server, the module's submodule tarball.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/qt6-5compat

## Build

Default options, as Arch: Core5Compat with ICU-backed codecs, and the Qt
Graphical Effects QML module (qt6-declarative, qt6-shadertools).

Module builds take the install layout from `library/qt6-base` (Arch's:
`/usr/lib/qt6`, `/usr/include/qt6`, `/usr/share/qt6`). Build tools and
qmake/CMake support files are in the `devel` facet.

## Tests

ctest runs the module tests offscreen. `tst_qxmlinputsource` reads from an
HTTP server on 127.0.0.1, so the recipe allows inet sockets.
The `module_includes` test configures a separate CMake project that finds
Qt6 only through the build's toolchain file, so the script configures with
Qt's `qt.toolchain.cmake`, as `qt-cmake` does.
