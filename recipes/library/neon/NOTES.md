# library/neon

- Upstream: https://notroj.github.io/neon/ and https://github.com/notroj/neon
- Releases: https://notroj.github.io/neon/ and
  https://github.com/notroj/neon/releases
- Source: the project's site on GitHub Pages.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/basicnet/neon.html#neon

## Build

- Built with OpenSSL (`--with-ssl`), no static library.
- The book regenerates the documentation only when wanted; the release
  tarball's manuals are installed unchanged, since `xmlto` is not
  available.

## Tests

`make check` runs the whole suite with `KEEP_GOING=1`.

## Workarounds

The tests run HTTP servers on loopback, so the recipe allows
`socket:inet` and `socket:inet6`.
