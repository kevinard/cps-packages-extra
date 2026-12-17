# library/webp-pixbuf-loader

- Upstream: https://github.com/aruiz/webp-pixbuf-loader
- Releases: https://github.com/aruiz/webp-pixbuf-loader/tags
- Source: GitHub's archive of the `0.2.7` tag (upstream publishes no
  release tarballs).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/webp-pixbuf-loader

## Build

Installs `libpixbufloader-webp.so` into GdkPixbuf's loader directory and a
thumbnailer entry. `-D update_cache=false`: the loader cache is the output
of apps/gdk-pixbuf's `pixbuf-loaders` trigger, which this package
requires so the loader is registered.

## Tests

`meson test` runs the loader tests on the bundled images.

## Workarounds

GdkPixbuf chooses a loader from the MIME type that shared-mime-info's
database guesses, and that database is the output of a trigger, which
build toolchains do not run. The tests use a private copy built with
`update-mime-database` (`system/shared-mime-info`), as library/gdk-pixbuf
does.
