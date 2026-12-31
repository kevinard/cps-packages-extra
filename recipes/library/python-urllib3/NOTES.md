# library/python-urllib3

- Upstream: https://github.com/urllib3/urllib3
- Releases: https://pypi.org/project/urllib3/
- Source: the PyPI sdist.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-urllib3

Written for `library/python-requests`; `system/cloud-init` also imports it
directly for its LXD and Scaleway data sources.

## Build

hatchling with hatch-vcs. The sdist has no Git metadata, so
`SETUPTOOLS_SCM_PRETEND_VERSION` gives the version. The optional extras
(Brotli, zstd, SOCKS, HTTP/2) are not required.

## Tests

None in the build: upstream's suite runs its test servers with hypercorn,
quart, trio and trustme, none of which the tree packages. The script checks
that the installed copy imports and has the right version.
