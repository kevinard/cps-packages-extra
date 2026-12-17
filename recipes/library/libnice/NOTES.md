# library/libnice

- Upstream: https://gitlab.freedesktop.org/libnice/libnice
- Releases: https://libnice.freedesktop.org/releases/
- Source: the project's release directory.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libnice

## Build

GnuTLS provides the crypto. UPnP port mapping (`gupnp`, through
gupnp-igd) is disabled: gupnp-igd is not in the tree. Arch's
`0001-Update-for-gupnp-igd-1.6.patch` is therefore not needed. gtk-doc
and examples are disabled.

`library/libnice` holds the library and GIR/typelib, `apps/libnice-tools`
the `stunbdc` and `stund` test tools, and `library/gst-plugin-nice` the
GStreamer `nice` plugin, so the library does not pull GStreamer.
GStreamer WebRTC (`webrtcbin` in `library/gst-plugins-bad`) links
`libnice` itself.

## Tests

`meson test` runs the whole suite. The agents talk over loopback UDP and
TCP and enumerate interfaces, so the recipe allows `socket:inet`,
`socket:inet6` and `socket:netlink-route`.

`test-set-port-range` and `test-slow-resolving` are removed from
`tests/meson.build`: they gather candidates without adding a local
address, so libnice takes the host's non-loopback interfaces, and the
build sandbox has only loopback.
