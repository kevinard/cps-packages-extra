# library/faac

- Upstream: https://github.com/knik0/faac
- Releases: https://github.com/knik0/faac/tags
- Source: GitHub's archive of the `faac-2.2` tag. The book uses
  `lfs-book/faac`, a fork that re-tags releases with shorter names; its
  archive unpacks to the same files.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/multimedia/faac.html#faac

FAAC 2.2 renamed its library, so its users need a rebuild
(`docs/blfs-migration.md`).

## Build

The recipe publishes `library/faac` (the libraries and headers) and
`apps/faac` (the `faac` encoder and its man page). Meson runs with
`--wrap-mode=nofallback`, so it never builds bundled subprojects.

## Tests

None: the book gives no runnable test target.
