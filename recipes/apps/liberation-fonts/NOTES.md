# apps/liberation-fonts

- Upstream: https://github.com/liberationfonts/liberation-fonts
- Releases: https://github.com/liberationfonts/liberation-fonts/releases
- Source: the prebuilt `liberation-fonts-ttf` tarball linked from the
  2.1.5 release notes (an attachment on upstream's GitHub project).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/ttf-liberation

## Build

Arch builds the `.ttf` files from the SFD sources with FontForge and
fonttools, which the tree does not have; upstream publishes the same
build as the `ttf` tarball, which the recipe installs to
`/usr/share/fonts/liberation`.
