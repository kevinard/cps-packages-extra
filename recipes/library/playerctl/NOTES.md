# library/playerctl

- Upstream: https://github.com/altdesktop/playerctl
- Releases: https://github.com/altdesktop/playerctl/releases
- Source: GitHub's archive of the release tag; the release page carries
  only a signature for it.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/playerctl

## Build

`library/playerctl` holds `libplayerctl`, its headers, GIR and typelib;
`apps/playerctl` holds `playerctl`, the `playerctld` daemon and its D-Bus
session service, man page and bash/zsh completions. gtk-doc is disabled
(not in the tree).

## Tests

Not run: the pytest suite needs `python-dbus-next`, which the tree does
not have, plus a D-Bus session.
