# library/qt6-shadertools

- Upstream: https://www.qt.io/ (repository: https://code.qt.io/qt/qtshadertools)
- Releases: https://download.qt.io/official_releases/qt/
- Source: the Qt Company's release server, the module's submodule tarball.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/qt6-shadertools

## Build

Upstream bundles glslang and SPIRV-Cross in `src/3rdparty` and offers no
system option for them; the bundled copies are used, as Arch does.

Module builds take the install layout from `library/qt6-base` (Arch's:
`/usr/lib/qt6`, `/usr/include/qt6`, `/usr/share/qt6`). Build tools and
qmake/CMake support files are in the `devel` facet.

## Tests

ctest runs the module tests offscreen.
