# library/minizip

- Upstream: https://www.zlib.net/ (contrib/minizip in https://github.com/madler/zlib)
- Releases: https://zlib.net/fossils/
- Source: the zlib release tarball `library/zlib` uses, from zlib.net.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/zlib (the `minizip` split)

## Build

As Arch: `autoreconf` in `contrib/minizip` (the release ships no generated
configure for it), then a shared-only build against the system zlib.
`crypt.h` is removed from the install: it is internal and clashes with
glibc's `crypt.h` (madler/zlib#229), as Arch does. KeePassXC links it.

## Tests

Upstream's round-trip test from the plain `Makefile` (`make test`): it
zips and unzips a file with `minizip` and `miniunz`, linked against a
static zlib built from the same tree. It runs before the autotools build,
whose `configure` replaces that `Makefile`.
