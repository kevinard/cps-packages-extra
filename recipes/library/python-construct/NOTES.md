# library/python-construct

- Upstream: https://github.com/construct/construct
- Releases: https://pypi.org/project/construct/
- Source: GitHub's tag archive, as Arch uses. The PyPI sdist lacks
  `tests/__init__.py` and `tests/declarativeunittest.py`, so its tests
  cannot run.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-construct

## Build

Setuptools builds the wheel. PyKeePass uses Construct's core parser.

## Tests

`pytest` uses the installed package first on `PYTHONPATH`. Collection
requires Arrow for the timestamp fixtures and `tests.declarativeunittest`
from the source tree. The encryption tests use `library/python-cryptography`.
Benchmark cases still execute once with timing disabled. The `test_overall_*`
and `test_compiled_example_*` fixtures include NumPy arrays, and are omitted
along with the named NumPy, LZ4, cloudpickle and Kaitai export tests. Those
optional modules are outside the toolchain.
