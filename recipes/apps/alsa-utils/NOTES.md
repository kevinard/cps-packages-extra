# apps/alsa-utils

- Upstream: https://www.alsa-project.org/ (repository: https://github.com/alsa-project/alsa-utils)
- Releases: https://www.alsa-project.org/files/pub/utils/
- Source: the ALSA project's release server.
- Book: https://www.linuxfromscratch.org/blfs/view/svn/multimedia/alsa-utils.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/alsa-utils

## Build

Configured as Arch does, with `--disable-xmlto`: the tree has no xmlto,
so the man pages are not generated. udev rules and the `alsa-restore` and
`alsa-state` units go under `/usr/lib`.

## Workarounds

alsactl keeps the mixer state in `/var/lib/alsa`; `make install` creates
that directory, the script removes it, and `alsa-utils.conf` (tmpfiles.d)
creates it at boot.
