# devel/qt6-tools

- Upstream: https://www.qt.io/ (repository: https://code.qt.io/qt/qttools)
- Releases: https://download.qt.io/official_releases/qt/
- Source: the Qt Company's release server, the module's submodule tarball.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/qt6-tools

## Build

Arch's options (`QT_INSTALL_XDG_DESKTOP_ENTRIES=ON`) without clang:
qdoc and the clang-based C++ parser of lupdate need libclang
(`FEATURE_clang=OFF`); lupdate keeps its built-in parser. The configure
test still looks for libclang through LLVM's CMake package, whose exports
name `devel/llvm`'s binaries, so `CMAKE_DISABLE_FIND_PACKAGE_WrapLibClang`
turns the lookup off. Assistant uses
its QTextBrowser backend: the litehtml backend needs litehtml and the
qlitehtml submodule, which the release tarball does not carry. One
package, as Arch: the tools, the QtHelp, QtDesigner and QtUiTools
libraries and their CMake files (KDE Frameworks find the Linguist tools
through them).

Module builds take the install layout from `library/qt6-base` (Arch's:
`/usr/lib/qt6`, `/usr/include/qt6`, `/usr/share/qt6`). Build tools and
qmake/CMake support files are in the `devel` facet.

## Tests

ctest runs the module tests offscreen.
The `module_includes` test configures a separate CMake project that finds
Qt6 only through the build's toolchain file, so the script configures with
Qt's `qt.toolchain.cmake`, as `qt-cmake` does.

The Linguist tests (`tst_lrelease`, `tst_lconvert`, `tst_lupdate`,
`tst_lcheck`, `tst_ltext2id`) and `tst_qtattributionsscanner` run the tools
from `QLibraryInfo`'s binaries and libexec paths, which upstream's CI fills by
installing into the Qt prefix. The script writes a `qt.conf` with
`MergeQtConf = true` next to each of those tests, the overlay Qt generates for
development builds, pointing those two paths at the build tree. `QLibraryInfo`
reads an application-directory `qt.conf` only when a `QCoreApplication`
exists, and `tst_lconvert` and `tst_ltext2id` use `QTEST_APPLESS_MAIN`, so
a `sed` switches those two to `QTEST_GUILESS_MAIN`.

`tst_qhelpcollectionhandler` runs without `SOURCE_DATE_EPOCH`: QtHelp clamps
the `.qch` timestamps it stores to it, so with it set every writable setup
sees a changed file and registers the documentation again, and the
`setupLargeIds(*-int64-max-writable)` rows then fail because the new rows'
ids would overflow. It is not SQLite (the FTS3/FTS4 difference from Arch
plays no part).
