# library/qt6-wayland

- Upstream: https://www.qt.io/ (repository: https://code.qt.io/qt/qtwayland)
- Releases: https://download.qt.io/official_releases/qt/
- Source: the Qt Company's release server, the module's submodule tarball.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/qt6-wayland

## Build

Since Qt 6.10 the Wayland client platform plugin is in qtbase
(`library/qt6-base`), and so is `qtwaylandscanner`; this module holds the Wayland Compositor module, the
client shell extensions and decorations. Default options, as Arch.

Module builds take the install layout from `library/qt6-base` (Arch's:
`/usr/lib/qt6`, `/usr/include/qt6`, `/usr/share/qt6`). Build tools and
qmake/CMake support files are in the `devel` facet.

## Tests

ctest runs the client and compositor tests offscreen; the client tests
use a compositor built into each test. `system/xkeyboard-config` gives the
compositor keyboard tests their keymaps.
