# library/xxhash

- Upstream: https://xxhash.com/ (repository: https://github.com/Cyan4973/xxHash)
- Releases: https://github.com/Cyan4973/xxHash/releases
- Source: GitHub's tag archive (releases carry no other tarball).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/xxhash

Not in any group's list; written by the print group because zathura
requires `libxxhash`.

## Build

Upstream's Makefile with `DISPATCH=1` (run-time selection of the SSE2,
AVX2 or AVX-512 code path), as Arch does. The static library is removed.
The recipe publishes `library/xxhash` (`libxxhash`, headers,
`libxxhash.pc`) and `apps/xxhash` (`xxhsum` and its `xxh*sum` links).

## Tests

`make check` runs xxhsum's sanity and CLI tests.
