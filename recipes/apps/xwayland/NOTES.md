# apps/xwayland

- Upstream: https://gitlab.freedesktop.org/xorg/xserver
- Releases: https://xorg.freedesktop.org/archive/individual/xserver/
- Source: x.org's release archive on xorg.freedesktop.org, because
  www.x.org/pub redirects to plain HTTP, which CPS refuses
  (`docs/blfs-migration.md`).
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/x/xwayland.html

## Build

Built standalone without `apps/xorg-server` (`Xserver.1` stays in the package).
Before deleting `protocol.txt`, the script checks that `X_REGISTRY_REQUEST`,
its only user, is off. `libXfont2` provides built-in `fixed`/`cursor` fonts,
so legacy X11 bitmap font packages are not required.

## Tests

`ninja test` runs the upstream Meson tests. The X protocol suites need
the xts and piglit frameworks, which existed only in canopa-linux's VM
and are not in the tree, so they skip.

## License

`COPYING` is the X server's, identical to `apps/xorg-server`'s, and the
expression is the same: each notice was matched against the SPDX
templates. Xwayland builds a subset of that tree, so some notices may
cover code it does not ship.

## Wayland-only

Standalone Xwayland: dropped leftover `apps/xorg-server`, `apps/xauth`, `apps/xset`, `apps/xdpyinfo`, legacy X11 bitmap fonts, and unused Cairo/Pango/libXaw toolchain dependencies.
