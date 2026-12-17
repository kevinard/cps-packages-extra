# apps/thunar-archive-plugin

- Upstream: https://gitlab.xfce.org/thunar-plugins/thunar-archive-plugin
- Releases: https://archive.xfce.org/src/thunar-plugins/thunar-archive-plugin/
- Source: the release tarball from archive.xfce.org.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/thunar-archive-plugin

## Build

Meson, as Arch, but with the default `/usr/libexec` instead of Arch's
`/usr/lib/xfce4` for the `.tap` helper scripts. `apps/xarchiver` installs
its `xarchiver.tap` in the same directory (`/usr/libexec/thunar-archive-plugin`),
which is where the plugin looks.

## Tests

None: the plugin has no test suite.

## Workarounds

None.
