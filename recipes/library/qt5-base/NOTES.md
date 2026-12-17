# library/qt5-base

- Upstream: https://www.qt.io/
- Releases: https://download.qt.io/archive/qt/5.15/
- Source: the Qt Company's 5.15.19 open-source submodule tarball.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/qt5-base

## Patches

- `0001-QSslCertificate-remove-manual-parsing-code-for-ASN.1.patch` and
  `0002-Update-sources-to-support-OpenSSL-4.patch`: let Qt 5 build against
  OpenSSL 4 (the tree has 4.1). Backports of Qt commits 0e240204b59c and
  e806630e694d, taken from Arch's qt5-base; not in a 5.15 open-source
  release. They apply in order.

## Build

Arch builds Qt 5 from KDE's Qt 5 patch collection (`5.15.19+kde`); this
tree uses the Qt Company's own 5.15.19 release, which has a tarball.
Configured with Arch's layout (`/usr/include/qt`, `/usr/lib/qt`,
`/usr/share/qt`) and options, minus what the tree lacks: the PostgreSQL
and MySQL drivers, libproxy, CUPS, tslib and the GTK platform theme. LTCG
and Arch's qmake flag patches are left out. The tools also get Arch's
`NAME-qt5` links. `/usr/lib/qt/bin` stays empty (the tools are in
`/usr/bin`), so the template has no rule for it. The `qdocconf` files under
`/usr/share/doc/qt` are collected (`doc` facet). `configure` finds `make` and `perl` with `which`, hence
`apps/which`. The build tools (`qmake`, `moc`, `rcc`, `uic`...) and
the mkspecs are in the `devel` facet.

## Tests

The QtCore tests (`tests/auto/corelib`) are built with qmake after the
main build and run offscreen on a private session bus, and a failure fails
the build. The rest of the suite is not built. The test environment:

- `-std=gnu++17`: GCC 16 defaults to C++20, where `tst_qcborstreamwriter`'s
  `u8` literals are `char8_t` and do not compile (Qt 5 builds itself as
  C++17).
- `SOURCE_DATE_EPOCH` is unset for the test build: rcc stamps resources
  with it, and `tst_qresourceengine::lastModified` expects no timestamp.
- `QT_FORCE_STDERR_LOGGING=1`: with `-journald`, messages go to the
  journal when stderr is not a terminal, and `tst_qmessagehandler` reads
  them from its helper's stderr.
- `system/tzdata` for the time zone tests (`QDate`, `QDateTime`,
  `QTimeZone`), and loopback TCP (`socket:inet`) for `QObject::moveToThread`
  and `QEventLoop::processEventsExcludeSocket`.

Skipped rows:

- `tst_QFile::moveToTrash` `home file` and `home dir` are added to Qt's
  `BLACKLIST` (run, failure ignored): the rename into the home trash fails
  with `EXDEV` across the sandbox's mounts.
- `tst_qstandardpaths::testCustomRuntimeDirectory` `environment:wrong-owner`
  is deleted from the test source: it points the runtime directory at `/`
  and expects a warning that `/` belongs to another user, but in the build
  sandbox `/` belongs to the builder. Blacklisting does not work for it:
  the unmet `ignoreMessage` aborts the test binary.

## Wayland-only

Built Wayland-only (`-no-xcb -no-xcb-xlib`); dropped X11/XCB client libraries.
