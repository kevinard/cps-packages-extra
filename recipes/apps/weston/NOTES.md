# apps/weston

- Upstream: https://gitlab.freedesktop.org/wayland/weston
- Releases: https://gitlab.freedesktop.org/wayland/weston/-/releases
- Source: the release tarball from GitLab's release page.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/weston

## Build

Meson with upstream's defaults, which match Arch: DRM, headless, Wayland, X11
and PipeWire backends; GL and Vulkan renderers; Xwayland (its module needs
`xcursor.pc`, from `library/libxcursor`); the desktop, IVI, kiosk and Lua
shells; LittleCMS color management; GStreamer remoting. The RDP and VNC
backends are off because FreeRDP and neatvnc are not in the tree, so Arch's
neatvnc patch is not needed and no `/etc/pam.d/weston-remote-access` is
installed. Helpers go to `/usr/libexec` instead of Arch's `/usr/lib/weston`.

Two packages: `library/libweston` (the library, its backend and renderer
modules, headers and protocol files) and `apps/weston` (the compositor, its
shell modules, clients and data).

## Tests

`meson test` runs the suite on the headless backend, with a private
`XDG_RUNTIME_DIR`.
The `xwayland` test binds an X11 socket in `/tmp/.X11-unix`, which the
build sandbox's empty `/tmp` lacks, so the script creates it first.

## Workarounds

None.
