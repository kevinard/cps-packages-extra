# library/python-arrow

- Upstream: https://github.com/arrow-py/arrow
- Releases: https://pypi.org/project/arrow/
- Source: PyPI's source distribution includes the tests.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-arrow

## Build

Construct creates Arrow timestamps while collecting its tests. The recipe
allows Flit 4, as Arch does, and uses `system/tzdata` for `zoneinfo`.

## Tests

Pytest runs against the staged installation. `test_simplejson` skips when
the optional `simplejson` module is absent.
