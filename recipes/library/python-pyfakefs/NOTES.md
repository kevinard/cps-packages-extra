# library/python-pyfakefs

- Upstream: https://github.com/pytest-dev/pyfakefs
- Releases: https://pypi.org/project/pyfakefs/
- Source: the PyPI sdist.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-pyfakefs

Written for `system/cloud-init`'s tests.

## Build

A setuptools wheel installed with pip. It includes the pytest plugin.

## Tests

`pyfakefs.tests.all_tests` (unittest) and the pytest plugin's tests
(`pyfakefs/pytest_tests`) run against the installed copy. Most of the suite runs
twice, against the fake and the real file system; the real runs skip unless
`TEST_REAL_FS` is set, as upstream's default. Windows and macOS tests, and the
pandas, xlrd and openpyxl tests, skip themselves.
