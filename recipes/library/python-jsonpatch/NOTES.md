# library/python-jsonpatch

- Upstream: https://github.com/stefankoegl/python-json-patch
- Releases: https://pypi.org/project/jsonpatch/
- Source: the PyPI sdist, which carries the tests.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-jsonpatch

Written for `system/cloud-init`, which merges cloud-config parts with it.

## Build

A setuptools wheel installed with pip, with the `jsonpatch` and `jsondiff`
commands.

## Tests

pytest runs `tests.py`, `property_tests.py` (with hypothesis) and the
module's doctests, as upstream's `pytest.ini` sets up. The tutorial's
doctest is deselected: one of its examples imports simplejson, which the
tree does not package.
