# apps/xdg-user-dirs

- Upstream: https://gitlab.freedesktop.org/xdg/xdg-user-dirs
- Releases: https://gitlab.freedesktop.org/xdg/xdg-user-dirs/-/tags
- Source: GitLab's archive of the `v0.20` tag.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/xdg-user-dirs.html

## Build

Built with `-D docs=true`, so the man pages need the DocBook
stylesheets.

## Tests

None: the package has no test suite.

## Workarounds

Build toolchains do not run `devel/docbook-xml`'s XML catalog trigger,
so the stylesheets' catalog fragments are never merged and `xsltproc`
cannot find them offline. The script sets `XML_CATALOG_FILES` to the
fragments in `/usr/share/xml/catalog.d` plus `/etc/xml/catalog`.
