# apps/noto-fonts-cjk

- Upstream: https://github.com/notofonts/noto-cjk
- Releases: https://github.com/notofonts/noto-cjk/releases (separate
  `SansX.YYY` and `SerifX.YYY` tags)
- Source: the OTC zips of the Sans2.004 and Serif2.003 releases. Arch
  checks out the repository at the 2024-07-30 commit that publishes
  Serif2.003, whose `*/OTC/*.ttc` files are these same fonts; the
  repository is 8 GB.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/noto-fonts-cjk

## Build

The version is the date of the newer release, as in Arch. The language
collections (`.ttc`, one per weight, holding the JP, KR, SC, TC and HK
faces) go to `/usr/share/fonts/noto-cjk`. Both zips ship the same OFL
text; the Sans copy is installed. `bsdtar` from `apps/libarchive-tools`
unpacks the zips.
