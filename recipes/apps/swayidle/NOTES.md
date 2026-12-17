# apps/swayidle

- Upstream: https://github.com/swaywm/swayidle
- Releases: https://github.com/swaywm/swayidle/releases
- Source: the release tarball on GitHub. Arch builds the signed tag from git.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/swayidle

## Build

Meson with Arch's options: logind support through `libsystemd` (`-Dlogind=enabled -Dlogind-provider=systemd`) and man pages. The bash, zsh and fish completions go to their default directories.

## Tests

None: swayidle has no test suite.
