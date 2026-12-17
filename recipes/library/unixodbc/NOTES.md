# library/unixodbc

- Upstream: https://www.unixodbc.org/ and https://github.com/lurcher/unixODBC
- Releases: https://github.com/lurcher/unixODBC/tags
- Source: GitHub's archive of the `v2.3.14` tag.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/unixodbc.html#unixodbc

The recipe publishes `library/unixodbc` (the driver manager libraries,
headers and docs) and `apps/unixodbc` (`isql`, `odbcinst` and the other
tools).

## Build

The script runs `autoreconf -fiv` to generate the build system from the
tag archive. Configuration goes to `/etc/unixODBC`, and the `doc`
directory is copied into `/usr/share/doc/unixODBC-2.3.14`, as the book
does.

## Tests

None: the book states that unixODBC has no test suite.
