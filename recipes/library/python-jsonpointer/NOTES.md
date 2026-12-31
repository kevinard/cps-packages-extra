# library/python-jsonpointer

- Upstream: https://github.com/stefankoegl/python-json-pointer
- Releases: https://pypi.org/project/jsonpointer/
- Source: the PyPI sdist, which carries the tests.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-jsonpointer

Written for `library/python-jsonpatch`.

## Build

A setuptools wheel installed with pip, with the `jsonpointer` command.

## Tests

unittest runs `tests.py` in the source tree, as upstream's `make test` does,
with the module and tutorial doctests that it adds. Its command-line tests
put the source tree on `PYTHONPATH` themselves, so they can't use the
installed copy; the module is the same single file.
