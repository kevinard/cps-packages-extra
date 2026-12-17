# apps/nextcloud-client

- Upstream: https://github.com/nextcloud/desktop
- Releases: https://github.com/nextcloud/desktop/releases
- Source: GitHub's archive of the release tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/nextcloud-client

## Patches

- `0001-include-QFileInfo-in-asyncimageresponse.patch`: fixes the build
  with Qt 6.12 (a header now only forward-declares `QFileInfo`). From Arch;
  not upstream yet.
- `0002-fixed-screen-for-TrayAccountMenuQtTest.patch`: gives a tray test a
  fixed offscreen screen size so its result does not depend on fonts. From
  Arch; not upstream yet.

## Build

Arch's options without the crash reporter (its library is not in the
release archive) and without the Dolphin plugin (KIO is not in the tree).
As Arch, bulk upload is turned off (nextcloud/desktop#5726). libcanberra
and libcloudproviders come from the gtk group, libp11 from this group.
Icons are rendered with `rsvg-convert` (`apps/librsvg-tools`). The default
`sync-exclude.lst` is installed in `/etc/Nextcloud`, where the client
reads it, as preserved configuration.

`KDE_INSTALL_LIBDIR=lib`: the build uses ECM's install directories, which
put libraries in `lib64` on a distribution ECM does not recognize.

## Tests

ctest runs the unit tests offscreen, as Arch does, without the SyncEngine,
Capabilities and SecureFileDrop tests, which exercise bulk upload. The
csync tests that need cmocka are configured out: the tree has no cmocka.
The push notification and account state tests talk to a WebSocket server
on 127.0.0.1, so the recipe allows inet sockets.
