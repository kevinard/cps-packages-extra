# library/soundtouch

- Upstream: https://www.surina.net/soundtouch/
- Releases: https://www.surina.net/soundtouch/ (the download links)
- Source: the project's own download site.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/multimedia/soundtouch.html#soundtouch

The recipe publishes `library/soundtouch` and `apps/soundtouch`
(`soundstretch`).

## Build

The script runs upstream's `./bootstrap` to generate `configure`, as the
book does, so the toolchain requests `build/autotools`.

## Tests

None: the book lists no upstream suite. `bin/run_test` only runs
`soundstretch` over sound files that are not in the release.
