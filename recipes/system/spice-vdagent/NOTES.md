# system/spice-vdagent

- Upstream: https://gitlab.freedesktop.org/spice/linux/vd_agent
- Releases: https://www.spice-space.org/download/releases/
- Source: the SPICE project's release directory.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/spice-vdagent

The SPICE guest agent: `spice-vdagentd`, the system daemon that talks to
the host over the `com.redhat.spice.0` virtio port, and `spice-vdagent`,
the per-session agent for clipboard sharing and display resizing in X11
sessions.

## Patches

- `CVE-2026-57965.patch`: integer overflow in `udscs_write()` leading to a
  heap overflow in the daemon. Upstream commit e3793986, after 0.23.0.
- `CVE-2026-57966.patch`: path traversal in file transfers from the host.
  Upstream commit c2eaec46, after 0.23.0; also adds a test case.

Drop both when a release has them. Arch's 0.23.0-1 carries neither.

## Build

Configured as Arch does: systemd session info, systemd units, GTK 3.
`devel/spice-protocol` was packaged for it. configure gets explicit `CFLAGS`
(`-O2 -g` unless the environment sets some): without them it adds its
developer flags, `-Werror` included, and GCC 16 with glibc 2.44 then fails
on a const-qualifier warning that upstream has not fixed. Arch's makepkg
always sets `CFLAGS`, so Arch never sees `-Werror` either. As in Arch, the daemon is in
`/usr/bin`, and its unit reads the optional `/etc/conf.d/spice-vdagentd`
(`SPICE_VDAGENTD_EXTRA_ARGS`) instead of Fedora's `/etc/sysconfig`. Arch
ships that file with an empty value; this package does not, since the
unit's `EnvironmentFile=-` makes it optional.

No unit declares `preset`: none has an `[Install]` section.
`spice-vdagentd.socket` is started by the udev rule when the SPICE port
appears, the user unit `spice-vdagent.service` is pulled in by
`graphical-session.target` through the link upstream installs, and the
XDG autostart file in `/etc/xdg/autostart` (preserved, as there is no
vendor directory for it) covers sessions without that target.
`/run/spice-vdagentd` comes from the upstream tmpfiles.d file.

## Tests

`make check` runs upstream's tests except `test-session-info`, which asks
logind for the session of its own process and fails outside a login
session; Arch removes it too. The script names the other three in
`TESTS`, so a test added upstream must be added there.
