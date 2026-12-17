# library/iptables

- Upstream: https://www.netfilter.org/projects/iptables/
- Releases: https://www.netfilter.org/projects/iptables/files/
- Source: netfilter.org's release directory.

## Build

Both backends are built, and the nftables one is the default (#33), as on
Arch, Fedora and Ubuntu: `iptables`, `ip6tables` and their `-save` and
`-restore` names link to `xtables-nft-multi`, so rules that tools such as
Docker and NetworkManager add land in the nftables ruleset that `nft list
ruleset` shows. The legacy backend stays available as `iptables-legacy`,
`ip6tables-legacy` and their `-save` and `-restore` names, Arch's layout.
There is no mediated link or alternative package: switching backends means
calling the `-legacy` names. `iptables-xml` exists only in the legacy
binary; upstream links it by absolute path, and the script makes the link
relative. `arptables`, `ebtables` and the `*-translate` tools are nft
only, as upstream installs them.

The nftables backend needs `library/libmnl` and `library/libnftnl`.
`libipq` (`--enable-libipq`, which the BLFS import carried) is gone:
nothing in the tree links it, and the kernel removed `ip_queue` in 3.5.
Not enabled, as no consumer needs them: the `connlabel` match
(`libnetfilter_conntrack`), `nfnl_osf` (`libnfnetlink`), the BPF compiler
(`libpcap`) and `nfsynproxy`.

`/etc/ethertypes` (ebtables' protocol names) ships in `library/iptables`
as preserved configuration: libxtables reads that path and no other.

The recipe publishes `library/iptables` (the libraries, headers,
extensions, xtables data and `/etc/ethertypes`) and `system/iptables`
(the tools and their man pages).

## Tests

Not run, because the build sandbox cannot provide what the suite
needs. Upstream's `make check` runs `xlate-test.py`, `iptables-test.py`
and `iptables/tests/shell/run-tests.sh`; all of them need root, and the
shell tests run each case under `unshare -n`.

Root in a private network namespace is available: with
`sandbox { allow "user-namespaces" }`, `unshare -rn` gives the build UID
0 and its own network namespace (tried on 2026-12-03). The tests still
fail there, because:

- The nftables backend, and `xlate-test.py`, which needs it, talk to the
  kernel over `NETLINK_NETFILTER` sockets. The sandbox allows only route
  netlink sockets (`socket:netlink-route`).
- The legacy backend needs the kernel's `ip_tables`, `iptable_filter` and
  `ip6_tables` tables, which a new network namespace gets only when the
  modules are loaded on the host. They were not, and a user namespace
  cannot load modules: every command failed with "Table does not exist
  (do you need to insmod?)".
- `iptables-test.py` creates namespaces with `ip netns` (iproute2) and
  `0008-unprivileged_0` switches users with `runuser`; both would also
  need adding to the toolchain.
