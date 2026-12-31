# library/python-jsonschema-specifications

- Upstream: https://github.com/python-jsonschema/jsonschema-specifications
- Releases: https://pypi.org/project/jsonschema-specifications/
- Source: the PyPI sdist.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-jsonschema-specifications

Written for `library/python-jsonschema`. It ships the JSON Schema
meta-schemas.

## Build

hatchling with hatch-vcs; `SETUPTOOLS_SCM_PRETEND_VERSION` gives the version.

## Tests

pytest runs the tests inside the installed package.
