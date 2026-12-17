# library/libraqm

- Upstream: https://github.com/HOST-Oman/libraqm
- Releases: https://github.com/HOST-Oman/libraqm/releases
- Source: the project's GitHub release asset.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libraqm

## Build

Meson with FriBiDi (not SheenBidi). The GTK-doc API reference Arch builds
is off: the tree has no gtk-doc.

## Tests

`meson test` runs the layout tests (a Python runner, hence `devel/python`).
