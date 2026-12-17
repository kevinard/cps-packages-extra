# apps/gsfonts

- Upstream: https://github.com/ArtifexSoftware/urw-base35-fonts
- Releases: https://github.com/ArtifexSoftware/urw-base35-fonts/tags
- Source: GitHub's tag archive (upstream publishes no release assets).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/gsfonts

## Patches

- `0001-remove-d050000l-generic-aliases.patch`: upstream commit 3c0ba3b
  (after 20200910) removes the generic `fantasy` alias for the D050000L
  dingbats font. Arch carries it.

## Build

Nothing is compiled. The OpenType fonts go to `/usr/share/fonts/gsfonts`
(the font path Ghostscript is configured with) and the AppStream metadata
to `/usr/share/metainfo`. The fontconfig alias files, which map
Helvetica, Times, Courier and the other core names to the URW fonts, go
to `/usr/share/fontconfig/conf.avail/69-urw-*.conf` with links in
`/etc/fonts/conf.d`, where `library/fontconfig` keeps its own links. The
Type 1, TrueType and AFM copies are not installed, as on Arch.

## Tests

None: the package has no test suite.
