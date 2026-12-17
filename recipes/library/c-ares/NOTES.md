# library/c-ares

- Upstream: https://c-ares.org/ (repository: https://github.com/c-ares/c-ares)
- Releases: https://github.com/c-ares/c-ares/releases
- Sources:
  - The project's GitHub release asset.
  - GitHub's archive of GoogleTest's `v1.17.0` tag, for the test suite
    only.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/basicnet/c-ares.html#c-ares

## Build

The recipe publishes `library/c-ares` (the library, headers and section 3
man pages) and `apps/c-ares` (`adig`, `ahost` and their man pages).

## Tests

The book has no test step; the recipe runs upstream's suite
(`CARES_BUILD_TESTS=ON`). GoogleTest is built from the pinned source and
installed into `/build/test-tools` with `env -u DESTDIR`, since CPS's
exported `DESTDIR` would otherwise put it in the package.

Two groups are excluded with `GTEST_FILTER`: the `Live` tests, which
query real DNS servers, and `SockStateDeliveryTest`, which needs a route
to a TEST-NET-1 address. The sandbox has only a loopback interface.

## Workarounds

The tests run mock DNS servers on the IPv4 and IPv6 loopbacks and list
the interface addresses, so the recipe allows `socket:inet`,
`socket:inet6` and `socket:netlink-route`. The toolchain requests
`system/iana-etc` so `/etc/services` exists.
