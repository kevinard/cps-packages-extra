# apps/simple-scan

- Upstream: https://gitlab.gnome.org/GNOME/simple-scan
- Releases: https://download.gnome.org/sources/simple-scan/
- Source: GNOME's release server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/simple-scan

## Build

Meson and Vala, GTK 4 and libadwaita, with libcolord (colour profiles for
scanners) and WebP export as Arch has them; PackageKit (driver install
prompts) is left out. Differences from Arch:

- The Mallard help (`help/`) is not built: it needs itstool, which needs
  libxml2's Python bindings, neither of which the tree has, and Yelp to
  be read. The script drops the `itstool` lookup and `subdir('help')`
  from `meson.build`.

The GSettings schema is installed; `apps/glib`'s `schemas` trigger
compiles the cache on the image.

## Tests

`meson test` has only the AppStream validation, which is skipped: the
tree has no `appstreamcli`.
