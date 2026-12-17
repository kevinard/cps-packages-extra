# library/qt6-declarative

- Upstream: https://www.qt.io/ (repository: https://code.qt.io/qt/qtdeclarative)
- Releases: https://download.qt.io/official_releases/qt/
- Source: the Qt Company's release server, the module's submodule tarball.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/qt6-declarative

## Build

Default options, as Arch, without `qmlls`: the QML language server needs
qtlanguageserver, which is in no group's list. Python runs code generators
at build time.

Module builds take the install layout from `library/qt6-base` (Arch's:
`/usr/lib/qt6`, `/usr/include/qt6`, `/usr/share/qt6`). Build tools and
qmake/CMake support files are in the `devel` facet.

`BUILD_WITH_PCH=OFF`: each module target writes its own precompiled
header, and together they overflowed the 20 GiB `/build` that builds had
when scratch was in RAM. It stays off: the headers are large and unused.

## Tests

Not run: the QML and Quick suite is thousands of test programs, more
than a build slot's time limit allows on top of the module itself. Arch does
not run it either.
