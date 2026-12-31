# library/python-requests

- Upstream: https://github.com/psf/requests
- Releases: https://pypi.org/project/requests/
- Source: the PyPI sdist.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-requests

Written for `system/cloud-init`.

## Build

A setuptools wheel installed with pip. requests verifies certificates with
`library/python-certifi`'s bundle; unlike Arch, it is not patched to read the
system bundle.

## Tests

None in the build: upstream's suite needs `pytest-httpbin`, `httpbin` and
`trustme`, which the tree does not package. The script checks that requests
imports without a `RequestsDependencyWarning` (which it raises when urllib3
or charset-normalizer is missing or too old) and prepares a request.
