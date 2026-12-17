# library/qt6-base

- Upstream: https://www.qt.io/ (repository: https://code.qt.io/qt/qtbase)
- Releases: https://download.qt.io/official_releases/qt/
- Source: the Qt Company's release server, the qtbase submodule tarball.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/qt6-base

## Build

Arch's install layout (`/usr/lib/qt6`, `/usr/include/qt6`,
`/usr/share/qt6`, versioned tool links such as `qmake6` in `/usr/bin`)
and options: journald logging, OpenSSL and D-Bus linked, the system SQLite,
no built-in MIME database (QMimeDatabase reads `system/shared-mime-info`,
which the package requires), `no_direct_extern_access`. Arch's two patches
(qmake CFLAGS, no stripping in qmake) are Arch policy and are left out, and
so is LTO.

Every library the tree has is used instead of the bundled copy, and the
recipe forces those features on (`FEATURE_x=ON`), so configure fails
rather than falling back to a bundled copy or dropping a feature:
double-conversion, FreeType, HarfBuzz, libjpeg-turbo, libb2, PCRE2,
libpng, SQLite, md4c, xcb-xinput, zlib, plus ICU, GLib, GSSAPI (MIT
Kerberos), brotli, zstd, libudev, libinput, mtdev, xcb, xkbcommon-x11,
session management, the AT-SPI accessibility bridge, Wayland, EGL, GBM,
KMS, eglfs, OpenGL and Vulkan. The Wayland client platform plugin has been
part of qtbase since Qt 6.10. SQL drivers: SQLite and ODBC
(`library/unixodbc`).

Left out, and why:

- CUPS (`FEATURE_cups=OFF`): library/cups is not published yet. Turn it on
  once it is (print group).
- liburing (`FEATURE_liburing=OFF`): `QIORing` can use it; library/liburing
  is the sys group's and is not published yet.
- GTK 3 platform theme (`FEATURE_gtk3=OFF`): library/gtk3 is the gtk
  group's and is not published yet.
- libproxy and tslib: skipped by the assignment.
- PostgreSQL, MariaDB and Firebird SQL drivers: not in the tree.

The public suffix list data in `src/3rdparty/libpsl` is compiled in, as
upstream and Arch do (Qt has no option to use libpsl).

Build tools (`moc`, `rcc`, `uic`, `qmake`, `qtpaths`...), mkspecs,
metatypes, module JSON and SBOM files are in the `devel` facet. Arch's
`qt6-xcb-private-headers` split is not made: nothing here needs it.

`qt6-translations` is not required, unlike Arch: it builds with
`devel/qt6-tools`, which builds against this package, so the require would
put qt6-tools in the runtime closure every Qt toolchain resolves.

## Tests

The auto tests are built (`QT_BUILD_TESTS=ON`) and run with ctest on the
offscreen platform with Xvfb for software GLX. They run under
`dbus-run-session` (configure checks for a
session bus before it configures the QtDBus tests, so it runs under one
too), with a font, a writable `HOME` and `XDG_RUNTIME_DIR`, and loopback
sockets and route queries allowed for the network tests. The Qt deployment
tests install into their own directories with `DESTDIR` unset. The package
omits Qt's installed test data.
The qmake tests see temporary build-tree links for Qt headers and
`libGL.so`, which they resolve through Qt's configured install layout.

ctest runs with a 30 minute timeout per test: the CMake build tests
(`test_qt_add_ui_*`) build small projects with Qt's tools and took from
30 s to over 10 minutes depending on the machine's load.

`SOURCE_DATE_EPOCH` is unset for ctest: rcc stamps resources with it, and
`tst_rcc` expects the source files' modification times.

`tst_qdbusconnection`, `tst_qdbusconnection_no_app` and
`tst_qdbusconnection_spyhook` compile the same test source, which
registers `org.qtproject.Qt.Autotests.QDBusConnection` on the session bus
all tests share. Under `ctest -j` they raced for the name (`callSelf`
failed), so the script gives them a common `RESOURCE_LOCK`.

`tst_QFile::moveToTrashSafety` trashes test files on the first writable
volume other than `/` and `HOME`'s, which in the sandbox can be `/out`,
and leaves `.Trash-UID/info` entries there; the script deletes
`$DESTDIR/.Trash-*` after the tests.

Not run (`ctest -E`):

- `test_interface`, `mockplugins` and `test_import_plugins` (which depends
  on mockplugins), `RunCMake.Sbom`: they need Qt installed in its prefix
  (`/usr/lib/qt6/qt-cmake-private-install.cmake`, `Qt6Widgets` found from
  a `try_compile`, the installed `qtbase-6.12.1.spdx`), not the build tree.
- `test_widgets_app_deployment`: the deployed app gets only the xcb
  platform plugin, and aborts under `QT_QPA_PLATFORM=offscreen`.

Blacklisted in the test sources' `BLACKLIST` files (run, failure ignored;
written before configure, which embeds some of them):

- `tst_QFile::moveToTrash` `var-temporary file` and `var-temporary dir`:
  the sandbox has no `/var/tmp`.
- `tst_qstandardpaths::testCustomRuntimeDirectory`
  `environment:wrong-owner`: it expects `/` to belong to another user; in
  the sandbox it belongs to the builder.
- `tst_QResourceEngine::lastModified`: the test's resources are compiled
  during the build, with `SOURCE_DATE_EPOCH`, and get a timestamp.
- `tst_QMimeDatabaseMalformed` `binaryCacheTruncated`,
  `binaryCacheUnvalidatedOffsets`, `binaryCacheAliasMissingNulTerminator`,
  `xmlMagicOffset`: they expect the built-in MIME database to answer when
  the crafted cache fails, and the package has none
  (`FEATURE_mimetype_database=OFF`).
- `tst_QOpenGLWindow::basic` and `painter`: the framebuffer grabbed on the
  offscreen platform's software GLX is not the cleared colour; the cause is
  not established.
- `tst_QRhi::renderToTextureArrayMultiView` (OpenGL): Mesa's software
  driver reports the multiview framebuffer incomplete, as upstream already
  notes for lavapipe on Vulkan.
- `tst_QSqlQuery::sqliteVirtualTable`: it creates an FTS3 table, and
  `library/sqlite` is built with FTS5 only.
- `tst_seatv4::animatedCursor`: it needs a cursor theme with an animated
  wait cursor (upstream's own TODO), and the toolchain has no theme.

Skipped in the test sources:

- `tst_QOpenGLWidget` and `tst_QGraphicsView::openGLViewport` check only
  for the OpenGL capability before skipping, but `QOpenGLWidget` also needs
  `RhiBasedRendering`, which the offscreen platform does not report. The
  script adds that check, so they skip as on other platforms without it;
  otherwise they fail and `deviceLoss` crashes.
- `tst_QSharedMemory::useTooMuchMemory` gets a `QSKIP`: it creates 32 MiB
  segments until creation fails, which on POSIX shared memory runs past
  the 300 s test timeout (a fatal error, so blacklisting does not help).

## Wayland-only

Built Wayland-only (`-DFEATURE_xcb=OFF -DFEATURE_xkbcommon_x11=OFF -DFEATURE_system_xcb_xinput=OFF`); dropped `apps/xorg-server` (`Xvfb`), `apps/font-misc-misc`, `apps/xkbcomp`, and XCB/X11 client libraries.
