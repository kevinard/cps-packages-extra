# apps/croscore-fonts

- Upstream: https://github.com/notofonts/noto-fonts (archived; the
  families now live at https://github.com/googlefonts/Arimo and friends)
- Releases: none; Arch pins commit `2725c70baa8b` of noto-fonts
  (2022-08-10), the version is that date.
- Source: the twelve hinted `.ttf` files and `LICENSE` from
  raw.githubusercontent.com at that commit. The repository's archive is
  several GB, so the recipe fetches the files it installs one by one.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/ttf-croscore

## Build

The fonts go to `/usr/share/fonts/croscore`. `set-weight-class.py` sets
the OS/2 weight class of `Arimo-BoldItalic.ttf` from 400 to 700 and
recomputes the checksums; Arch makes the same change with a `ttx` round
trip, which needs fonttools. The epoch is the commit time.

## License

The noto-fonts repository's `LICENSE` is the Apache License 2.0, which
covers the croscore families in it.
