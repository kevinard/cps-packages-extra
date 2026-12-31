# library/python-jsonschema

- Upstream: https://github.com/python-jsonschema/jsonschema
- Releases: https://pypi.org/project/jsonschema/
- Source: the PyPI sdist, which carries the tests and the JSON Schema test
  suite (`json/`).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-jsonschema

Written for `system/cloud-init`, which validates cloud-config with it.

## Build

hatchling with hatch-vcs and hatch-fancy-pypi-readme;
`SETUPTOOLS_SCM_PRETEND_VERSION` gives the version. The format checkers'
optional dependencies are not required.

## Tests

pytest runs `jsonschema/tests`, with `JSON_SCHEMA_TEST_SUITE` pointing at
`json/`. `test_exceptions.py` imports jsonpath-ng at the top, but only the
JSON path rendering tests use it; the tree does not package it, so the
script moves the import into those tests, which then skip.
