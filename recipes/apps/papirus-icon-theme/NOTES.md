# apps/papirus-icon-theme

- Upstream: https://github.com/PapirusDevelopmentTeam/papirus-icon-theme
- Releases: https://github.com/PapirusDevelopmentTeam/papirus-icon-theme/releases
- Source: GitHub's archive of the release tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/papirus-icon-theme

## Build

`make install` copies the four themes to `/usr/share/icons`. The themes
inherit `hicolor`, so the package requires `apps/hicolor-icon-theme`.

## Workarounds

No `icon-theme.cache` is generated: `gtk-update-icon-cache` comes with
GTK, which a build toolchain does not run as a trigger. GTK falls back to
scanning the directories without a cache.
