# library/libutempter

- Upstream: https://github.com/altlinux/libutempter
- Releases: https://github.com/altlinux/libutempter/tags
- Source: GitHub's archive of the `1.2.3-alt1` tag (upstream publishes no
  tarball).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libutempter

## Build

The plain Makefile, as Arch. Its default target builds no static library.

## Workarounds

The helper `/usr/lib/utempter/utempter` must be setgid `utmp` (mode
2711) to write utmp and wtmp; Arch sets that with a tmpfiles.d `z` rule.
The `utmp` group (created by systemd's `basic.conf`) is not yet listed in
`docs/accounts.md`, so the helper ships plain `0755`: tmux and terminal
emulators work, but their sessions are not recorded in utmp. Adding the
row and `group="utmp" mode="2711"` fixes it.

## Tests

The distribution has no test suite.
