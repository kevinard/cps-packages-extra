# library/libsrtp

- Upstream: https://github.com/cisco/libsrtp
- Releases: https://github.com/cisco/libsrtp/tags
- Source: GitHub's archive of the release tag (upstream publishes no
  tarballs).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libsrtp

## Build

Configured as Arch does: NSS provides the ciphers
(`-Dcrypto-library=nss`), and the NSS key derivation is disabled. The
Doxygen documentation is not built.

## Tests

`meson test` runs the whole suite, including the pcap replay test
(libpcap) and `rtpw_test`, which sends RTP over loopback UDP: the recipe
allows `socket:inet`. `system/procps-ng` is requested because the test
scripts use `kill` and `ps`.
