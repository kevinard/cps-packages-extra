# apps/whois

- Upstream: https://github.com/rfc1036/whois
- Releases: https://github.com/rfc1036/whois/tags
- Source: GitHub's archive of the `v5.6.6` tag.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/basicnet/whois.html

## Build

The package ships `whois`, `mkpasswd` and the translations. Expect's
recipe is built without its own `mkpasswd`, so this is the only one
(`docs/blfs-migration.md`). The toolchain requests `devel/gettext` for
the translations.

## Tests

None: the package has no test suite.
