# apps/catfish

- Upstream: https://gitlab.xfce.org/apps/catfish
- Releases: https://archive.xfce.org/src/apps/catfish/
- Source: the release tarball from archive.xfce.org.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/catfish

## Build

Meson, as Arch. Catfish is Python and loads GTK 3, Xfconf and Pango through
GObject introspection, so the package requires those libraries, PyGObject,
dbus-python, pexpect, `which` and xdg-utils. The locate backend uses
`apps/plocate` when installed; Zeitgeist is not in the tree, so that
backend is never available.

## Tests

None: catfish has no test suite.

## Workarounds

None.
