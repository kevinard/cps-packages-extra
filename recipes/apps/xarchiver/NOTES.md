# apps/xarchiver

- Upstream: https://github.com/ib/xarchiver
- Releases: https://github.com/ib/xarchiver/tags
- Source: GitHub's archive of the tag (upstream publishes no release
  tarballs; the repository carries a generated configure and the built
  HTML manual).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/xarchiver

## Build

Autotools against GTK 3 with the manual, icons and the Thunar plugin
script, as Arch, except that `xarchiver.tap` goes to the default
`/usr/libexec/thunar-archive-plugin`, where `apps/thunar-archive-plugin`
looks (Arch moves both to `/usr/lib/xfce4`). `configure` falls back to
GTK 2 whenever `pkg-config` cannot resolve `gtk+-3.0`, so the script passes
`--disable-gtk2` to make GTK 3 required. Arch's own
`xarchiver.appdata.xml` is not upstream's and is not added. The archivers
themselves (bsdtar, 7zip, unzip, zstd...) are run on demand and are not
required.

## Tests

None: xarchiver has no test suite.

## Workarounds

None.
