# apps/tmux

- Upstream: https://github.com/tmux/tmux/wiki
- Releases: https://github.com/tmux/tmux/releases
- Source: the release asset of the `3.8` tag (`configure` generated).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/tmux

## Build

Configured as Arch does: sixel images, systemd socket activation and
cgroup scopes, utmp records through libutempter.

## Tests

Not run: the release tarball has no test suite (the `regress/` scripts
are only in git, and need a terminal).
