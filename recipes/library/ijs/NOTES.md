# library/ijs

- Upstream: https://www.openprinting.org/download/ijs/
- Releases: https://www.openprinting.org/download/ijs/download/
- Source: OpenPrinting's download server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/ijs

## Build

`autoreconf -fi` first, as Arch does: the 2004 tarball carries an old
libtool. The recipe publishes `library/ijs` (`libijs`, headers,
`ijs-config` in the `devel` facet) and `apps/ijs` (the
`ijs_client_example` and `ijs_server_example` programs upstream installs).
Arch also installs `ijs_spec.pdf`; this recipe does not.

The license is the MIT banner at the top of the sources (Arch's
`AGPL-3.0-or-later` is wrong); the script copies it from `ijs.c`.

## Tests

None: the package has no test suite.
