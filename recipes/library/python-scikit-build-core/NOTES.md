# library/python-scikit-build-core

- Upstream: https://github.com/scikit-build/scikit-build-core
- Releases: https://pypi.org/project/scikit-build-core/
- Source: the PyPI sdist, which carries the tests.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-scikit-build-core

Not in any group's list: written as the build backend of
`library/python-argon2-cffi-bindings`, which builds its extension with
CMake through scikit-build-core.

## Build

hatchling with hatch-vcs, which takes the version from the sdist's
`PKG-INFO`.

## Tests

`pytest -m "not network and not isolated"`: the deselected tests fetch
packages from PyPI or build in a fresh virtualenv with them.
`tests/test_fileapi.py` and `tests/test_name_main.py` are ignored because
they import cattrs, which the tree does not package.

The suite runs without `DESTDIR`: CMake would install the test projects
under it and leave their wheels empty.

The two `test_abi3_wheel` tests are deselected: they expect the module
suffix `.abi3.so`, and Python 3.15 builds `.abi3t.so`.
