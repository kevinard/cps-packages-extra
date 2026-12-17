# library/md4c

- Upstream: https://github.com/mity/md4c
- Releases: https://github.com/mity/md4c/releases
- Source: GitHub's archive of the `v0.6.0` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/md4c

## Build

Publishes `library/md4c` (`libmd4c`, `libmd4c-html`) and `apps/md4c`
(`md2html`). Qt 6 links it for `QTextMarkdownReader`.

## Tests

`scripts/run-tests.py`, as upstream's CI runs it: the CommonMark spec, the
extension and regression suites and the pathological inputs, through
`md2html`. `devel/python` is requested for it.
