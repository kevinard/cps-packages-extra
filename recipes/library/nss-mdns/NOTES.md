# library/nss-mdns

- Upstream: https://github.com/avahi/nss-mdns
- Releases: https://github.com/avahi/nss-mdns/releases
- Source: GitHub release asset.
- Book: not in BLFS.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/nss-mdns

## Build

Plain configure. The modules (`libnss_mdns*.so.2`) talk to avahi-daemon over
its socket at run time, so Avahi is a runtime requirement only.

Nothing happens until `/etc/nsswitch.conf` (owned by `system/glibc`) lists
the module on its `hosts:` line, e.g.
`hosts: files mdns_minimal [NOTFOUND=return] dns`.

## Tests

`make check` (unit tests built with `library/check`).
