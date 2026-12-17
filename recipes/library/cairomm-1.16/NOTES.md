# library/cairomm-1.16

- Upstream: https://www.cairographics.org/cairomm/
- Releases: https://www.cairographics.org/
- Source: the project's release server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/cairomm-1.16

The `cairomm-1.16` API (series 1.16 and later, here 1.18) on libsigc++ 3,
used by gtkmm 4 and pangomm 2.48. `library/cairomm` is the libsigc++ 2 API.

## Build

Built from the release tarball, which carries the generated sources, so
maintainer mode (mm-common, Arch's `-D maintainer-mode=true`) and the
Doxygen reference are off.

## Tests

`meson test` runs the Boost.Test suite; the toolchain requests
`library/boost` for it. The FreeType font face and scaled font tests
match any font through fontconfig, so the toolchain also requests
`apps/dejavu-fonts`.
