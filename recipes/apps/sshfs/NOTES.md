# apps/sshfs

- Upstream: https://github.com/libfuse/sshfs
- Releases: https://github.com/libfuse/sshfs/releases
- Source: GitHub release asset.
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/postlfs/sshfs.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/sshfs

## Build

Meson, man page with docutils' rst2man. `mount.sshfs` and
`mount.fuse.sshfs` are links to `sshfs` in `/usr/bin`.

## Tests

`meson test --suite unit` (the cache unit tests), as upstream's
`test/meson.build` recommends. The pytest suite mounts FUSE file systems
over ssh to localhost, which the sandbox cannot do.
