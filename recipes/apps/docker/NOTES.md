# apps/docker

- Upstream: https://github.com/moby/moby (daemon), https://github.com/docker/cli (client)
- Releases: https://github.com/moby/moby/releases, https://github.com/docker/cli/tags
- Source: GitHub's archives of moby's `docker-v29.10.1` tag and the cli's
  `v29.10.1` tag, which vendor their modules, and of tini's `v0.19.0` tag.
- Book: https://docs.docker.com/engine/install/binaries/
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/docker

## Build

One package, as in Arch: the client, the daemon (`dockerd`,
`docker-proxy`) and `docker-init`.

- moby: `hack/make.sh dynbinary` with `DOCKER_GITCOMMIT` set to the tag's
  commit, since the archive has no git history. Arch's `apparmor` tag is
  dropped (no AppArmor in the tree); `seccomp` is no longer a build tag.
- cli: `vendor.mod` is linked as `go.mod`, as `scripts/with-go-mod.sh`
  does, then `make dynbinary` and `make manpages` (man pages through
  `devel/go-md2man`).
- tini: `tini-static`, installed as `/usr/bin/docker-init`, as moby's
  `hack/dockerfile/install/tini.installer` does.
  `CMAKE_POLICY_VERSION_MINIMUM=3.5` because tini predates CMake 4.

`-B gobuildid` gives the Go binaries the GNU build ID CPS's stripper needs.
`docker.socket` uses the `docker` group, which `docker.conf` creates. The
group owns no packaged file.

## Patches

- `0001-netns-tests-skip-unprivileged.patch`: test helper only (Tests);
  not upstream.

## Tests

`go test` over moby's main module without `integration/` (what
`hack/test/unit` runs for it), and over the cli without `e2e/`, as
`make test-unit` does. Most tests that need root or a daemon skip
themselves. The sandbox allows loopback sockets for the tests that serve
or proxy on them, `devel/git` and `system/tzdata` are in the toolchain
for the ones that run git and load time zones. moby's tests run without `-trimpath`, so gotest.tools
can read the test sources it quotes in assertions, and with
`bundles/dynbinary-daemon` in `PATH`, where the daemon config tests look
for `docker-proxy`. The timeout is 30 minutes: `libnetwork/networkdb`'s
gossip tests run in real time and took over 10 on a loaded builder.

`0001-netns-tests-skip-unprivileged.patch` makes the tests that create a
network namespace skip when not root. Without it they fail while holding
a package lock, and the next such test hangs until the 10-minute timeout.

moby tests skipped by name, which need what the sandbox lacks and do not
skip themselves:

- SCTP sockets: `TestSCTP{4,6}Proxy`, `TestSCTP{4,6}ProxyNoListener`.
- `chown` to other IDs (`graphdriver/vfs`): `TestVfsSetup`,
  `TestVfsCreateEmpty`, `TestVfsCreateBase`, `TestVfsCreateSnap`,
  `TestVfsSetQuota`. The same for `graphdriver/btrfs`, whose tests run
  only when the build's `/tmp` is on Btrfs: `TestBtrfsSetup`,
  `TestBtrfsCreateEmpty`, `TestBtrfsCreateBase`, `TestBtrfsCreateSnap`,
  `TestBtrfsSubvolDelete`.
- Mapping container ID 1000 (`internal/layer`): `TestMountAndRegister`,
  `TestLayerRelease`, `TestStoreRestore`, `TestTarStreamStability`,
  `TestRegisterExistingLayer`, `TestTarStreamVerification`,
  `TestLayerSize`, `TestLayerMigrationNoTarsplit`, `TestMountInit`,
  `TestMountSize`, `TestMountChanges`, `TestMountApply`.
- A netlink handle in the host namespace, which `libnetwork.New` needs
  for the bridge driver: in `daemon/libnetwork`, every test that creates
  a controller outside a test network namespace (`TestEndpointStore`,
  `TestEndpointStoreReadDoesNotCache`, `TestEndpointStoreDeleteRacingRead`,
  `TestNewLoadsCaches`, `TestInvalidRemoteDriver`, `TestValidRemoteDriver`,
  `TestNetworkStore`, `TestNetworkStoreDeleteRacingRead`, `TestDNSOptions`,
  `TestDNSRebuildAfterUpgradeWithStaleHash`, `TestNoPersist`,
  `TestStoreChangesHoldCacheLock`, `TestControllerGetSandbox`,
  `TestSandboxAddEmpty`, `TestBoltdbBackend`); and
  `TestCreateSpecPreservesCDIAdditionalGIDs`, `TestValidateLink` and
  `TestValidateSubLink` (ipvlan and macvlan).
- A cBPF socket filter (`SO_ATTACH_FILTER`), which the sandbox refuses
  (`libnetwork/portallocator`): `TestRepeatAllocation`,
  `TestAllocateExactPort`, `TestAllocateExactPortForMultipleAddrs`,
  `TestAllocateExactPortInUse`, `TestAllocateRangePortInUse`,
  `TestSocketBacklogEqualsSomaxconn`,
  `TestPacketsAreDroppedUntilDetachSocketFilter`.
- `ip netns` and `unshare` as root: `TestCreateVeth` (bridge),
  `TestSandboxGC` (osl).
- `TestContainerWarningHostAndPublishPorts` expects IPv4 forwarding on;
  the sandbox's network namespace has it off.
- `TestAllocator/TestAllocatorRestoreForDuplicateIPs` (swarmkit's
  allocator suite, `cnmallocator`) waits 5 seconds for an allocation and
  times out on a loaded builder; it passed in one of three runs here.
- `TestC8dSnapshotterWithUsernsRemap` needs the host's userns-remap
  setup (`dockremap` subordinate IDs).
- Writing `/etc/docker/plugins` (remote network and IPAM drivers):
  `TestGetEmptyCapabilities`, `TestGetExtraCapabilities`,
  `TestGetInvalidCapabilities`, `TestRemoteDriver`,
  `TestRemoteDriverJoinDstName`, `TestDriverError`, `TestMissingValues`,
  `TestRollback`, `TestGetCapabilities`,
  `TestGetCapabilitiesFromLegacyDriver`, `TestGetDefaultAddressSpaces`.
- Running `iptables` as root (`libnetwork/iptables`): `TestReloaded`,
  `TestNewChain`, `TestLink`, `TestPrerouting`, `TestOutput`,
  `TestConcurrencyWithWait`, `TestCleanup`.
- Moving interfaces between namespaces (`libnetwork/osl`):
  `TestAddInterfaceInParallel`, `TestRemoveInterfaceTwice`.
- `TestAtomicRemoveAllNotExist` expects `ENOENT` renaming `/not-exist`;
  the read-only root gives `EROFS`.
- Bind mounts (`volume/safepath`): `TestJoinGoodSymlink`,
  `TestJoinWithSymlinkReplace`, `TestJoinCloseInvalidates`.

The cli skips `TestRunBuildFromGitHubSpecialCase`, which clones from
github.com.

## Runtime

dockerd's bridge networking programs the firewall with `iptables` and
`ip6tables`, so the package requires `system/iptables` (#33). Those names
are the nftables backend of iptables (`xtables-nft-multi`), so Docker's
rules appear in `nft list ruleset` beside everything else.

Docker's own nftables firewall backend (`"firewall-backend":
"nftables"`, which runs `nft` from `system/nftables`) is left at
upstream's default, off. Docker's documentation calls it experimental in
29.x, with options and behavior that may change; it cannot run in Swarm
mode, overlay networks still use iptables, it has no `DOCKER-USER`
chain, and it does not turn on IP forwarding itself. Revisit when
upstream drops the experimental label.

## License

moby, the cli and tini (MIT) are installed under `usr/share/licenses/docker/`.
Go links the vendored modules statically: their license files go under
`vendor/` there, and the expression adds their licenses. `go-digest`'s
and `spdx/tools-golang`'s `LICENSE.docs` cover documentation that is not
installed.
