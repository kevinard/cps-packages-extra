# apps/xkbcomp

- Upstream: https://gitlab.freedesktop.org/xorg/app/xkbcomp
- Releases: https://xorg.freedesktop.org/archive/individual/app/
- Source: x.org's release archive on xorg.freedesktop.org, because
  www.x.org/pub redirects to plain HTTP, which CPS refuses
  (`docs/blfs-migration.md`).
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/x/x7app.html

## Build

Configured with `$XORG_CONFIG` from `/etc/profile.d/xorg.sh`, which
`devel/xorg-build-config` provides.

## Tests

None: the Automake build declares no tests.

## License

`COPYING`: HPND (Silicon Graphics, Digital 1988), MIT-open-group (The
Open Group) and HPND-DEC (Digital 1990).
