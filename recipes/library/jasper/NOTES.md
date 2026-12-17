# library/jasper

- Upstream: https://jasper-software.github.io/jasper/ (repository: https://github.com/jasper-software/jasper)
- Releases: https://github.com/jasper-software/jasper/tags
- Source: GitHub's archive of the `version-4.2.9` tag.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/jasper.html#jasper

## Build

Configured as the book does, without the LaTeX documentation
(`JAS_ENABLE_DOC=NO`) and without an install RPATH. The recipe publishes
`library/jasper` (the library, headers and docs) and `apps/jasper` (the
tools and man pages).

## Tests

`make test` runs the upstream suite.
