# library/gsm

- Upstream: https://www.quut.com/gsm/
- Releases: https://www.quut.com/gsm/ (the tarballs are listed on the page)
- Source: the upstream site.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/gsm

## Patches

- `0001-build-shared-library.patch`: builds `libgsm.so.1` instead of the
  static `libgsm.a` upstream's Makefile makes, and links toast and the
  tests against it. Arch's `gsm-shared.patch`, regenerated so it applies
  to 1.0.24 without fuzz; not upstream.
- `0002-relative-toast-links.patch`: the installed `untoast` and `tcat`
  become relative links to `toast`. Arch's `gsm-fix-toast-install.patch`;
  not upstream.

## Build

Upstream's plain Makefile with `-fPIC`. The library keeps Arch's
`libgsm.so.1.0.22` file name. The recipe publishes `library/gsm` (library,
header in `/usr/include/gsm`, section 3 pages) and `apps/gsm` (`toast`,
`untoast`, `tcat`).

## Tests

The release ships without the codec test vectors (`make tst` prints
"cannot provide the test data" and succeeds), so the script runs
`make addtst`, which checks the fixed-point arithmetic primitives against
`add-test/add_test.dta`. The `add` program reports a mismatch on stderr
but exits 0, so the script fails the build on any reported mismatch.
