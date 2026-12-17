# apps/noto-fonts

- Upstream: https://github.com/notofonts/notofonts.github.io
- Releases: the monthly `noto-monthly-release-YYYY.MM.DD` tags
- Source: GitHub's archive of the monthly tag (1.1 GB). Arch clones the
  same tag; the fonts are otherwise spread over one release per script
  repository under https://github.com/notofonts.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/noto-fonts

## Build

As Arch's `noto-fonts`: the hinted TrueType fonts of every family,
without the condensed, semi-bold and extra-light/bold variants (Arch's
`noto-fonts-extra`, not packaged), go to `/usr/share/fonts/noto`. The
script extracts only those files and `LICENSE`.

`46-noto-*.conf` and `66-noto-*.conf` are Arch's packaging files (from
the Arch package repository, checked in here): they make Noto Sans and
Noto Serif the preferred `sans-serif` and `serif` families. Arch enables
them through its fontconfig hook and `conf.default`; here the package
installs them to `conf.avail` and links them into `/etc/fonts/conf.d`,
the only place Fontconfig reads enabled files from, like the links
`library/fontconfig` ships there.
