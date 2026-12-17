# library/liburing

- Upstream: https://github.com/axboe/liburing
- Releases: https://github.com/axboe/liburing/tags
- Source: GitHub's archive of the `liburing-2.15` tag (upstream publishes
  no tarball).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/liburing

## Patches

All fix tests that failed on the build machine (outside the sandbox too):

- `0002-test-waitid-accept-ETIME.patch`: `waitid.t` accepts the `-ETIME`
  that current kernels return for a fired linked timeout. Upstream 5ff7510.
- `0003-test-wait-timeout-use-registered-clock.patch`: `wait-timeout.t`
  reads the clock it registered on the ring; with `CLOCK_BOOTTIME` its
  deadlines were already past on any machine that had suspended.
  Upstream d0bf538.
- `0004-test-reg-fd-only-relax-submit-check.patch`: `reg-fd-only.t`
  accepts a submit count above the new SQEs on SQPOLL rings. Upstream
  72d5caf.
- `0005-test-reg-fd-only-wait-for-sq-space.patch`: `reg-fd-only.t` waits
  for SQ space when `io_uring_get_sqe()` returns NULL instead of
  crashing; SQPOLL can post a batch's CQEs before it moves the SQ head.
  Not upstream.

Drop 0002 to 0004 at the next release.

## Build

Its own `configure` (not autoconf) and Makefile, as Arch. The static
libraries are removed. `configure` probes for `clang` to build the BPF
tests; the toolchain has none, so they are left out.

## Tests

`make runtests` runs the suite in `test/` against the build machine's
kernel; tests for features the kernel lacks skip themselves. The sandbox
denies the io_uring system calls and IP sockets by default, so the recipe
allows them.

Skipped:

- `test_no_new_privs_required` in `cbpf_filter.t`: it expects BPF filter
  registration to fail without `no_new_privs`, but the sandbox already
  sets it.
- `min-timeout-wait.t`: it allows 45 to 55 ms for a 50 ms wait, which a
  loaded build machine misses.
- `iowait.t`: it expects the CPU time charged across a sleep to fall
  within 10 to 50 ms, which a loaded build machine misses, even with
  upstream's fix (4cf7343) that retries and then skips on busy CPUs.
