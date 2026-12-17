# library/qt5-svg

- Upstream: https://www.qt.io/
- Releases: https://download.qt.io/archive/qt/5.15/
- Source: the Qt Company's 5.15.19 open-source submodule tarball.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/qt5-svg

## Build

Arch builds Qt 5 from KDE's Qt 5 patch collection (invent.kde.org/qt/qt,
`5.15.19+kde`); this tree uses the Qt Company's own 5.15.19 release, which
has a tarball. A plain qmake build, as Arch does.

## Tests

The module's own tests (`qicon_svg`, `qsvgdevice`, `qsvggenerator`,
`qsvgplugin`, `qsvgrenderer`) are built with qmake and run offscreen. The
`cmake`, `installed_cmake` and `bic` checks need an installed Qt.
