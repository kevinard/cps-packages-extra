# apps/plocate

- Upstream: https://plocate.sesse.net/ (repository: https://git.sesse.net/?p=plocate)
- Releases: https://plocate.sesse.net/download/
- Source: upstream's download directory. The tarball has no top-level
  directory, so the script extracts it into one.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/plocate

## Build

As Arch: the systemd service and timer (enabled through a
`timers.target.wants` link, which is what Arch's timer patch amounts to),
`locate` as a link to plocate, the database group `locate`.
`updatedb.conf` is Arch's, with the pacman path dropped and a few more
virtual file systems and `/run` pruned; updatedb reads only
`/etc/updatedb.conf`, so it ships there as preserved configuration.

## Accounts

`plocate.sysusers` creates the `locate` group; updatedb gives the database
that group (mode 0640). plocate itself must be setgid `locate` (2755) to
read it, but `locate` is not listed in `docs/accounts.md`, so plocate ships
plain `0755` and only root can search until the row is added and the
`file` action gets `group="locate" mode="2755"`.

## Tests

The meson build defines no tests.

## Workarounds

`plocate.tmpfiles` creates `/var/lib/plocate` for the database; the
script removes the copy meson's install script makes under `DESTDIR`.
`--sbindir=bin` puts `updatedb` and `plocate-build` in `/usr/bin`, and
`locate` and `locate.1` link to `plocate` and `plocate.1`, as in Arch.
