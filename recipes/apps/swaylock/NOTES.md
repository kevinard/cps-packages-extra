# apps/swaylock

- Upstream: https://github.com/swaywm/swaylock
- Releases: https://github.com/swaywm/swaylock/releases
- Source: the release tarball on GitHub. Arch builds the signed tag from git.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/swaylock

## Build

Meson with PAM (`library/linux-pam`), gdk-pixbuf for background images other than PNG, and man pages, as Arch. `/etc/pam.d/swaylock` (`auth include login`) is preserved configuration: the tree's Linux-PAM is built without a vendor directory, so it reads service files only from `/etc/pam.d`. With PAM, swaylock needs no setuid bit.

## Tests

None: swaylock has no test suite.
