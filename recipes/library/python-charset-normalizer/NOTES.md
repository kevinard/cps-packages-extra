# library/python-charset-normalizer

- Upstream: https://github.com/jawah/charset_normalizer
- Releases: https://pypi.org/project/charset-normalizer/
- Source: the PyPI sdist, which carries the tests.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-charset-normalizer

Written for `library/python-requests`.

## Build

setuptools, through upstream's `_build_hook` backend. That hook compiles the
modules with mypyc only when `CHARSET_NORMALIZER_USE_MYPYC` is set, so the
wheel is pure Python, as on Arch. It installs the `normalizer` command.

## Tests

pytest runs `tests` against the installed copy, with the installed
`normalizer` on `PATH` for the command-line tests.
