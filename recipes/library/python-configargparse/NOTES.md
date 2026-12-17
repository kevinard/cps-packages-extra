# library/python-configargparse

- Upstream: https://github.com/bw2/ConfigArgParse
- Releases: https://pypi.org/project/ConfigArgParse/
- Source: the PyPI sdist, which carries the tests.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-configargparse

Not in any group's list: `apps/rofimoji` requires it.

## Build

setuptools with setuptools-scm; the sdist's `PKG-INFO` gives the version.

## Tests

pytest runs the suite against the installed copy. YAML tests use
`library/python-yaml`; the TOML-writing tests skip themselves, since the
`toml` package is not in the tree (reading uses `tomllib`).
