# apps/nerd-fonts-symbols

- Upstream: https://github.com/ryanoasis/nerd-fonts
- Releases: https://github.com/ryanoasis/nerd-fonts/releases
- Source: the `NerdFontsSymbolsOnly.tar.xz` release asset, which holds
  both fonts, `10-nerd-font-symbols.conf` and `LICENSE`. Arch downloads
  the same files one by one from the tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/ttf-nerd-fonts-symbols

## Build

Two packages, as Arch splits them: `apps/nerd-fonts-symbols` (the
proportional font and the fontconfig file) and
`apps/nerd-fonts-symbols-mono`. Arch's third package, `-common`, only
holds the configuration and license, so it is folded into the first.
`10-nerd-font-symbols.conf` goes to `conf.avail` and is not enabled, as in
Arch: it maps icon code points to "Symbols Nerd Font" for applications
that ask fontconfig by code point.
