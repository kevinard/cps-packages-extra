# system/dhcpcd

- Upstream: https://github.com/NetworkConfiguration/dhcpcd
- Releases: https://github.com/NetworkConfiguration/dhcpcd/releases
- Source: the release tarball.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/dhcpcd

Written for `system/cloud-init`. Before the network is configured, cloud-init
runs a DHCP client once to reach the provider's metadata service, and it
knows only dhcpcd, dhclient and udhcpc. Canopa's networking is
systemd-networkd or NetworkManager, so the package ships no units: dhcpcd only
runs when a program starts it.

## Build

Configured as Arch does: `/usr/bin`, hooks in `/usr/lib/dhcpcd`, leases in
`/var/lib/dhcpcd`, and privilege separation as the `dhcpcd` user. As Arch,
`noipv4ll` is added to `dhcpcd.conf`. The user comes from a `sysusers.d` file
and the state directories from a `tmpfiles.d` file, which replace Arch's
packaged `/var/lib/dhcpcd`.

## Tests

`make test` runs upstream's unit tests (the hash and HMAC tests).
