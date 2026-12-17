# apps/kanshi

- Upstream: https://gitlab.freedesktop.org/emersion/kanshi
- Releases: https://gitlab.freedesktop.org/emersion/kanshi/-/releases
- Source: the release tarball from GitLab's release page.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/kanshi

## Build

Meson with man pages. Arch enables `-Dipc=enabled` (the `kanshictl` command), which needs the varlink library vali; vali is in no group's list, so IPC is disabled and `kanshictl` is not built. `library/libscfg` parses the configuration.

## Tests

None: kanshi has no test suite.
