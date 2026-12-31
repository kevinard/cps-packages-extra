# library/python-referencing

- Upstream: https://github.com/python-jsonschema/referencing
- Releases: https://pypi.org/project/referencing/
- Source: the PyPI sdist, which carries the tests and the referencing suite.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-referencing

Written for `library/python-jsonschema`.

## Build

hatchling with hatch-vcs; `SETUPTOOLS_SCM_PRETEND_VERSION` gives the version.
typing-extensions is only needed before Python 3.13, so it is not required.

## Tests

pytest runs the tests inside the installed package (`--pyargs referencing`),
with `REFERENCING_SUITE` pointing at the sdist's `suite`,
which holds the JSON referencing suite.
