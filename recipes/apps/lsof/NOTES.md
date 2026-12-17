# apps/lsof

- Upstream: https://github.com/lsof-org/lsof
- Releases: https://github.com/lsof-org/lsof/releases
- Source: the release asset of the `4.99.7` tag (`configure` generated).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/lsof

## Build

Configured as Arch does: `--enable-security` (users see only their own
processes' files) with `--enable-no-sock-security` (sockets of all
processes stay visible), and libtirpc for RPC port names. liblsof is
built and installed too, as upstream does.

## Tests

`make check` runs the test scripts in `tests/` and `lib/dialects/linux/tests`
against the build's own processes. They open TCP and UDP sockets on
loopback, so the recipe allows IP sockets. Skipped: `case-20-mmap.bash`,
which creates and loop-mounts an ext4 image inside `unshare --mount`.
`case-20-ux-socket-endpoint-unaccepted.bash` is skipped too: it waits for
sock_diag to report a queued Unix connection, which never happens in the
build sandbox, so its helper never exits and the suite hangs.

The tests run one at a time (`make -j1 check`). With `+E`, lsof scans
every process, and as soon as one holds a UNIX socket it asks
`NETLINK_SOCK_DIAG` for the peers; the sandbox refuses that socket and
lsof exits with "netlink socket error". Run in parallel, the endpoint
tests (`case-20-eventfd-endpoint`, `case-20-pipe-endpoint`,
`case-20-pipe-no-close-endpoint`, `case-20-pty-endpoint`) failed whenever
`LTunix` or another test had a UNIX socket open at the same moment.
