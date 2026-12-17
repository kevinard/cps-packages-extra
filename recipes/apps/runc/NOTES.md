# apps/runc

- Upstream: https://github.com/opencontainers/runc
- Releases: https://github.com/opencontainers/runc/releases
- Source: the signed release tarball `runc-1.6.0.tar.xz`, which vendors its modules.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/runc

## Build

`make runc man` with the Makefile's default tags, `seccomp` and
`libpathrs` (libpathrs is linked as a shared library, so
`library/libpathrs` is in the toolchain). The release has no git history,
so `COMMIT` is set to the tag. make still prints "git: command not found": the
Makefile runs `git describe` for `COMMIT` even when the command line sets
it. It is harmless. External linking gives the binary the GNU
build ID CPS's stripper needs. The binary goes to `/usr/bin`, as in Arch;
the man pages come from `devel/go-md2man`.

## Tests

`go test` with the release tags over every package but
`libcontainer/integration`, whose test setup downloads busybox and Debian
images with curl and whose tests need root. Most tests that need root,
cgroups or CRIU skip themselves. The bats integration tests need a
container runtime environment and do not run.

The `libcontainer/configs/validate` tests use `/var` as the container
rootfs, which must exist; the sandbox has no `/var`, so the script points
them at `/tmp`.

Skipped:

- `TestFactoryLoadContainer`: needs a cgroup mount in mountinfo; `/sys` is
  empty in the sandbox.
- `TestNsenterValidPaths`, `TestNsenterChildLogging`: `setns` into a PID
  namespace, which needs `CAP_SYS_ADMIN`.

## License

runc is Apache-2.0. Go links the vendored modules statically: the script
installs their license files under `usr/share/licenses/runc/vendor/`, and
the expression adds their licenses (BSD-2-Clause, BSD-3-Clause, MIT,
MPL-2.0).
