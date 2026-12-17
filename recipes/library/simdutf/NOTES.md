# library/simdutf

- Upstream: https://simdutf.github.io/simdutf/ and
  https://github.com/simdutf/simdutf
- Releases: https://github.com/simdutf/simdutf/releases
- Source: GitHub's archive of the `v9.5.0` tag (codeload endpoint).
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/simdutf.html#simdutf.
  The version follows the BLFS development book (r13.1-712); see
  `docs/blfs-migration.md`.

The recipe publishes `library/simdutf` and `apps/simdutf` (its tool).

## Build

`-D SIMDUTF_CXX_STANDARD=20` builds with C++20; the reason is not
recorded.

## Tests

`ninja test` runs the upstream suite.
