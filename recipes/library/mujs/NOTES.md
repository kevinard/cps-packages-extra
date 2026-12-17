# library/mujs

- Upstream: https://mujs.com/ (repository: https://codeberg.org/ccxvii/mujs)
- Releases: https://mujs.com/downloads/
- Source: the project's download server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/mujs

## Build

Upstream's Makefile, `release` target, `install-shared`. Arch's patch only
passes its CFLAGS and LDFLAGS and is not applied.

Upstream links `libmujs.so` without a SONAME, so CPS could not generate
the library dependency of programs linking it (mupdf). The script adds
`-Wl,-soname,libmujs.so` to that link line and checks the edit applied.
The name stays unversioned, as Arch ships it (`provides=libmujs.so`).

The recipe publishes `library/mujs` (`libmujs.so`, `mujs.h`, `mujs.pc`)
and `apps/mujs` (`mujs` and `mujs-pp`, which link the library statically).

## Tests

None: the release has no test suite.
