# apps/brightnessctl

- Upstream: https://github.com/Hummer12007/brightnessctl
- Releases: https://github.com/Hummer12007/brightnessctl/tags
- Source: GitHub tag archive.
- Book: not in BLFS.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/brightnessctl

## Build

`make ENABLE_SYSTEMD=1`, as Arch does: writes go through logind's
`SetBrightness` for the active session, so there is no setuid bit and no
udev rule.

## Tests

None upstream.
