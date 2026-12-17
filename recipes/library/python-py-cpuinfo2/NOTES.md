# library/python-py-cpuinfo2

- Upstream: https://github.com/akx/py-cpuinfo2, the maintained fork of
  https://github.com/workhorsy/py-cpuinfo
- Releases: https://pypi.org/project/py-cpuinfo2/
- Source: PyPI

Written for this tree as a dependency of
`library/python-pytest-benchmark`, which requires this fork since 5.3;
no book page. It installs the `cpuinfo` module and command, like the
original py-cpuinfo.

## Tests

pytest runs `tests/` against the built wheel in a venv.
