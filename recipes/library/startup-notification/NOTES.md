# library/startup-notification

- Upstream: https://gitlab.freedesktop.org/xdg/startup-notification
- Releases: https://www.freedesktop.org/software/startup-notification/releases/
- Source: freedesktop.org's release directory (0.12 from 2011 is the last
  release).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/startup-notification

## Build

Plain `./configure`; the 2011 tarball's generated build system works
as is, so the recipe does not run `autoreconf` as Arch does.

## Tests

None: the programs in `test/` are interactive X11 examples, not a suite.
