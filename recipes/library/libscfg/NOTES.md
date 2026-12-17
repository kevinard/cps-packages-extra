# library/libscfg

- Upstream: https://codeberg.org/emersion/libscfg
- Releases: https://codeberg.org/emersion/libscfg/tags
- Source: Codeberg's archive of the tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libscfg

## Build

Meson with upstream's defaults, as Arch: the shared library, header and `.pc` file. kanshi uses it.

## Tests

`meson test` runs the parser tests.
