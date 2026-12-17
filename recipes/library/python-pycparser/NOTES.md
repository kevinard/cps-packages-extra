# library/python-pycparser

- Upstream: https://github.com/eliben/pycparser
- Releases: https://pypi.org/project/pycparser/
- Source: PyPI

Written for this tree as the C parser of `library/python-cffi`; no book
page.

## Tests

Upstream's `make test` (`python3 -m unittest discover`) runs in the
source tree. The toolchain requests `build/base` for `cpp`, which the
preprocessor tests run; without it they skip themselves.
