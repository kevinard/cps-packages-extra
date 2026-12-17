# system/mailcap

- Upstream: https://github.com/InfrastructureServices/mailcap (Fedora's mailcap)
- Releases: https://github.com/InfrastructureServices/mailcap/tags
- Source: GitHub's archive of the `r2-1-54` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/mailcap

## Build

`/etc/mime.types` and `/etc/mailcap` are the paths programs look up
(Python's mimetypes, web servers, mail clients); there is no `/usr`
default, so they ship as preserved configuration. The nginx copy of
mime.types that `make install` generates is not shipped.

## Tests

`make check` validates mime.types with upstream's `test.py`.
