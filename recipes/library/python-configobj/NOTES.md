# library/python-configobj

- Upstream: https://github.com/DiffSK/configobj
- Releases: https://pypi.org/project/configobj/
- Source: the PyPI sdist, which carries the tests.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-configobj

Written for `system/cloud-init`, which reads and writes INI-style files with it.

## Build

A setuptools wheel installed with pip. It installs the `configobj` and
`validate` modules.

## Tests

pytest runs `src/tests` against the installed copy.
