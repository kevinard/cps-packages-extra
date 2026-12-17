# apps/sane-airscan

- Upstream: https://github.com/alexpevzner/sane-airscan
- Releases: https://github.com/alexpevzner/sane-airscan/tags
- Source: GitHub's tag archive (no release tarballs).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/sane-airscan

## Build

Upstream's Makefile (Avahi, GnuTLS, libxml2, libjpeg, libpng, libtiff).
It installs the backend as `/usr/lib/sane/libsane-airscan.so.1`, the
`airscan-discover` tool, `airscan.conf` and the `dll.d/airscan` entry that
makes libsane load it; both live in `/etc/sane.d`, the only place SANE
reads configuration, and are preserved. Arch adds an unversioned
`libsane-airscan.so` link; libsane's dll backend opens the `.so.1` name,
so this recipe does not.

## Tests

`make check` runs the URI and zeroconf unit tests.
The zeroconf test lists interfaces through an AF_NETLINK route socket,
so the recipe allows `socket:netlink-route`; refused, the test crashes.
