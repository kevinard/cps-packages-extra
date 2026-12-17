# library/libbs2b

- Upstream: https://bs2b.sourceforge.net/
- Releases: https://sourceforge.net/projects/bs2b/files/libbs2b/
- Source: the project's SourceForge release files.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libbs2b

## Patches

- `0001-format-security.patch`: fixes a non-literal `printf` format in
  `bs2bconvert`. Arch's `formatsecurity.diff`; not upstream.

## Build

The release's own `configure`, with `--disable-static`. Arch runs
`autoreconf` only because current Automake rejects the `dist-lzma` option;
the shipped `configure` does not need regenerating. The recipe publishes
`library/libbs2b` and `apps/libbs2b-tools` (`bs2bconvert`, `bs2bstream`,
linked against libsndfile).

## Tests

Upstream has no test suite; `make check` only checks that the build is
complete.
