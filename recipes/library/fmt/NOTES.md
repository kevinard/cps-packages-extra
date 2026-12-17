# library/fmt

- Upstream: https://fmt.dev/ (repository: https://github.com/fmtlib/fmt)
- Releases: https://github.com/fmtlib/fmt/tags
- Source: GitHub's archive of the `12.2.1` tag.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/fmt.html#fmt

## Build

Shared library. The tree is configured once without tests, as the book
does, then reconfigured with `FMT_TEST=ON` to build them.

## Tests

`ninja test` runs the upstream suite.
