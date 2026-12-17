# apps/containerd

- Upstream: https://github.com/containerd/containerd
- Releases: https://github.com/containerd/containerd/releases
- Source: GitHub's archive of the `v2.4.3` tag, which vendors its modules.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/containerd

## Build

`make` and `make man`, with the version and revision set to the tag (the
archive has no git history). Setting `EXTRA_LDFLAGS` on the command line
drops the Makefile's `-s -w`; `-B gobuildid` gives every binary, the
internally linked `containerd-shim-runc-v2` too, the GNU build ID CPS's
stripper needs. `GO_GCFLAGS` carries `-buildmode=pie`, as in Arch. The
btrfs snapshotter builds against `library/btrfs-progs`'s headers. The
service file comes from the source with `/usr/bin` paths.

make prints "git: command not found" and "inconsistent vendoring in
.../api": the Makefile computes `TEST_REQUIRES_ROOT_PACKAGES` with
`git grep` and `API_PACKAGES` with `go list` in the unvendored `api`
module on every run. Only the test targets use them, the version comes
from `VERSION` and `REVISION`, and the messages are harmless.

## Tests

`go test -race` over every package but `integration/`, which is what
`make test` runs for the main module. Tests that need root skip
themselves. The sandbox allows loopback sockets for the tests that serve
HTTP with `httptest`. `make test` also tests the `api` module, which has no
vendored modules of its own and cannot build offline, so it is left out.

Skipped because `/sys` is empty in the sandbox: `opts.IsCgroup2UnifiedMode`
statfs `/sys/fs/cgroup` and panics without it, which aborts the package.

- `internal/cri/config`: `TestValidateConfig` (its `cgroup_writable` case
  calls it while building the test table).
- `internal/cri/server`, every test that builds or updates a container
  spec (`WithResources` checks for the hugetlb controller):
  `TestUpdateOCILinuxResource`, `TestBaseOCISpec`,
  `TestBaseRuntimeSpec`, `TestCDIInjections`, `TestCgroupNamespace`,
  `TestContainerAndSandboxPrivileged`,
  `TestContainerAnnotationPassthroughContainerSpec`,
  `TestContainerCapabilities`, `TestContainerSpecCommand`,
  `TestContainerSpecDefaultPath`, `TestContainerSpecReadonlyRootfs`,
  `TestContainerSpecTty`, `TestContainerSpecWithExtraMounts`,
  `TestGeneralContainerSpec`, `TestHostname`, `TestMaskedAndReadonlyPaths`,
  `TestMountPropagation`, `TestNoDefaultRunMount`,
  `TestNonRootUserAndDevices`, `TestPidNamespace`,
  `TestPodAnnotationPassthroughContainerSpec`, `TestPrivilegedBindMount`,
  `TestPrivilegedDevices`, `TestProcessUser`, `TestUserNamespace`,
  `TestUserNamespaceWithHostNetwork`.

## License

containerd is Apache-2.0. Go links the vendored modules statically: the
script installs their license files under
`usr/share/licenses/containerd/vendor/`, and the expression adds their
licenses. `go-digest`'s `LICENSE.docs` (CC-BY-SA-4.0) covers its
documentation, which is not installed.
