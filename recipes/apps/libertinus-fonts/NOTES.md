# apps/libertinus-fonts

- Upstream: https://github.com/alerque/libertinus
- Releases: https://github.com/alerque/libertinus/releases
- Source: the project's GitHub release asset.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libertinus-font (`otf-libertinus`)

## Build

The static OpenType fonts go to `/usr/share/fonts/libertinus`, as Arch's
`otf-libertinus` does. The TrueType copies (Arch's `ttf-libertinus`) are
not packaged: they hold the same glyphs, and only one of the two can be
installed in Arch anyway. The PDF specimens and the font log go to the
`doc` facet.
