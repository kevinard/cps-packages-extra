# library/gumbo-parser

- Upstream: https://codeberg.org/gumbo-parser/gumbo-parser
- Releases: https://codeberg.org/gumbo-parser/gumbo-parser/releases
- Source: Codeberg's tag archive (upstream publishes no other tarball).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/gumbo-parser

## Build

Meson, which upstream ships next to autotools (Arch uses autotools). The
package holds `libgumbo`, its headers and `gumbo.pc`.

## Tests

`meson test` runs the GoogleTest suite.
