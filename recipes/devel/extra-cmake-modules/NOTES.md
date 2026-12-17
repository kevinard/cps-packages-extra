# devel/extra-cmake-modules

- Upstream: https://invent.kde.org/frameworks/extra-cmake-modules
- Releases: https://download.kde.org/stable/frameworks/
- Source: KDE's release server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/extra-cmake-modules

## Build

`BUILD_DOC=OFF`: the HTML and QtHelp documentation need Sphinx, which the
tree does not have. Only CMake files; the package requires `devel/cmake`.

## Tests

ctest runs the module tests, with `DESTDIR` unset: several tests install
into a tree of their own and compare it with the expected files.

The toolchain has no Qt, which keeps the recipe a leaf that everything KDE
can build on. Upstream's `if (TARGET Qt6::Core)` checks configure out most
tests that need Qt (logging categories, PO/QM tools, QML modules), but not
these, which fail looking for Qt 5's `qmake` or `Qt5Core` and are skipped
with `ctest -E`:

- `ExecuteKDEModules`, `KDEFetchTranslations`
- `KDEInstallDirsTest.vars_in_sync_*`, `KDEInstallDirsTest.not_cache_variable`
- `ecm_add_tests-single_tests`, `ecm_add_tests-multi_tests` and their
  `ecm_add_tests_did_run-*` checks
