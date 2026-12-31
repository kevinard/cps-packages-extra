# library/python-pyserial

- Upstream: https://github.com/pyserial/pyserial
- Releases: https://pypi.org/project/pyserial/
- Source: the PyPI sdist.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-pyserial

Written for `system/cloud-init`, whose SmartOS and CloudSigma data sources read
their metadata from a serial port. 3.5, from 2020, is the last release.

## Build

setuptools. It installs `pyserial-miniterm` and `pyserial-ports`.

## Tests

The unit tests, in the source's `test` directory against the installed copy,
on the `loop://` port: `-P` keeps the source copy out of the path. Upstream's
`run_all_tests.py` uses `unittest.findTestCases`, which Python 3.13 removed,
so the script runs `python3 -m unittest` there instead. The asyncio tests need
a real port and skip.
