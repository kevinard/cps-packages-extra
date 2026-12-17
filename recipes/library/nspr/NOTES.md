# library/nspr

- Upstream: https://firefox-source-docs.mozilla.org/nspr/
- Releases: https://archive.mozilla.org/pub/nspr/releases/
- Source: Mozilla's release archive.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/nspr.html#nspr

## Build

As the book does: two `sed` edits stop the build from installing two
unneeded release scripts and the static libraries, and configure uses
`--with-mozilla --with-pthreads --enable-64bit`.

## Tests

Not run. The book advises against running the suite on the optimized
release build; it needs non-optimized NSPR and NSS trees side by side.
