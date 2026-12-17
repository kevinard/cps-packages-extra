# library/qt6-websockets

- Upstream: https://www.qt.io/ (repository: https://code.qt.io/qt/qtwebsockets)
- Releases: https://download.qt.io/official_releases/qt/
- Source: the Qt Company's release server, the module's submodule tarball.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/qt6-websockets

## Build

With the QML bindings (qt6-declarative), as Arch.

Module builds take the install layout from `library/qt6-base` (Arch's:
`/usr/lib/qt6`, `/usr/include/qt6`, `/usr/share/qt6`). Build tools and
qmake/CMake support files are in the `devel` facet.

## Tests

ctest runs the module tests offscreen; they serve on loopback, so the
recipe allows inet sockets. `QML_IMPORT_PATH` points `tst_qmlwebsockets` at
the QtWebSockets QML module in the build tree.
The `module_includes` test configures a separate CMake project that finds
Qt6 only through the build's toolchain file, so the script configures with
Qt's `qt.toolchain.cmake`, as `qt-cmake` does.
