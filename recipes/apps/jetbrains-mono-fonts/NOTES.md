# apps/jetbrains-mono-fonts

- Upstream: https://github.com/JetBrains/JetBrainsMono
- Releases: https://github.com/JetBrains/JetBrainsMono/releases
- Source: the project's GitHub release asset.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/ttf-jetbrains-mono

## Build

Nothing is compiled: the static `.ttf` files go to
`/usr/share/fonts/jetbrains-mono`, as Arch's `ttf-jetbrains-mono` does
(Arch uses `fonts/TTF`). `bsdtar` from `apps/libarchive-tools` unpacks the
zip. The variable fonts and the web fonts in the archive are not installed.
