# apps/tumbler

- Upstream: https://gitlab.xfce.org/xfce/tumbler
- Releases: https://archive.xfce.org/src/xfce/tumbler/
- Source: the release tarball from archive.xfce.org.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/tumbler

## Build

Autotools with the pixbuf, JPEG, font (FreeType), cover (curl), ODF (libgsf),
desktop-file and video (ffmpegthumbnailer, media group) thumbnailers and the
XDG cache plugin. Dropped against Arch: PDF (the tree's poppler is built
without poppler-glib), RAW (libopenraw is not in the tree) and EPUB
(libgepub is not in the tree); GStreamer is off, as in Arch.

`tumbler.rc` stays in `/etc/xdg/tumbler` as preserved configuration: tumblerd
finds it only through `XDG_CONFIG_DIRS`, whose default is `/etc/xdg`. Two
packages: `apps/tumbler` (tumblerd, plugins, services) and `library/tumbler`
(libtumbler-1).

## Tests

None: tumbler has no test suite.

## Workarounds

None.
