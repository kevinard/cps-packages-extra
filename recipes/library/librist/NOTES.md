# library/librist

- Upstream: https://code.videolan.org/rist/librist
- Releases: https://code.videolan.org/rist/librist/-/tags
- Source: VideoLAN GitLab's archive of the `v0.2.20` tag (upstream
  publishes no other tarball).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/librist

## Patches

- `0001-disable-multicast-tests.patch`: comments out the three multicast
  send and receive tests, which need a multicast route. Arch's patch; not
  upstream.

## Build

Mbed TLS 3 (`library/mbedtls3`) for encryption and SRP, the tree's lz4.
cJSON is not in the tree, so the bundled copy is built in
(`-Dbuiltin_cjson=true`, hidden symbols); `-Dfallback_builtin=false` keeps
the other dependencies from silently falling back to bundled copies.
libmicrohttpd is not in the tree either: the Prometheus statistics
endpoint is served over a UNIX socket only. The recipe publishes
`library/librist` and `apps/librist-tools`.

## Tests

`meson test` runs the cmocka unit tests and the loopback send and receive
tests (the recipe allows `socket:inet` and `socket:inet6`), except the
multicast ones the patch removes.
