# library/python-responses

- Upstream: https://github.com/getsentry/responses
- Releases: https://pypi.org/project/responses/
- Source: the PyPI sdist, which carries the tests.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-responses

Written for `system/cloud-init`'s tests.

## Build

A setuptools wheel installed with pip.

## Tests

pytest runs `responses/tests`, which the wheel leaves out, with
`--asyncio-mode=auto` as upstream's `tox.ini`. The recorder tests write TOML
with `library/python-tomli-w`. The passthrough and recorder tests that start a
server with pytest-httpserver skip: it is not packaged, and a `conftest.py`
that the script writes turns its fixture into a skip.
