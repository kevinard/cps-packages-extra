# library/libgsf

- Upstream: https://gitlab.gnome.org/GNOME/libgsf
- Releases: https://download.gnome.org/sources/libgsf/
- Source: GNOME's release server.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/libgsf.html

Version 1.14.60 comes from the BLFS development book (see
docs/blfs-migration.md); canopa-linux built 1.14.58.

## Build

`library/gdk-pixbuf` is requested for the Office thumbnailer. The recipe
publishes `library/libgsf` (the library, headers, translations, thumbnailer
entry, and API documentation in the `doc` facet) and `apps/libgsf-tools`
(`gsf`, `gsf-vba-dump`, `gsf-office-thumbnailer` and their man pages).

canopa-linux installed license files from a reviewed list in its VM; the
script now installs the usual license files from the source tree.

## Tests

None run: the book says the package has no working test suite.
