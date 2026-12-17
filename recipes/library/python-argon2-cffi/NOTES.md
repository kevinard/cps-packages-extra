# library/python-argon2-cffi

- Upstream: https://github.com/hynek/argon2-cffi
- Releases: https://github.com/hynek/argon2-cffi/releases
- Source: GitHub's archive of the tag; the PyPI sdist leaves out
  `tests/`.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-argon2-cffi

## Build

hatchling with hatch-vcs and hatch-fancy-pypi-readme. The archive has no
git metadata, so `SETUPTOOLS_SCM_PRETEND_VERSION` gives hatch-vcs the
version.

## Tests

`pytest` with hypothesis, against the installed package.
