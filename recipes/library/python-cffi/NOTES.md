# library/python-cffi

- Upstream: https://github.com/python-cffi/cffi
- Releases: https://pypi.org/project/cffi/
- Source: PyPI

Written for this tree as a dependency of `library/python-cryptography`;
no book page.

## Build

setup.py finds the tree's libffi through pkg-config.

## Tests

pytest runs the whole suite (`src/c` and `testing/`) against the built
wheel in a venv, from the project root as upstream's CI does. Many tests
compile C code with GCC. Two groups skip themselves because they need
PyPI:

- `testing/cffi0/test_zintegration.py` runs `virtualenv` and then
  `pip install setuptools --upgrade`; without `virtualenv` it skips.
- `testing/cffi1/test_cffi_gen_src_meson.py` installs meson-python and
  cffi into a fresh venv with pip; the toolchain leaves meson-python out,
  so it skips.

The embedding tests build executables that start a Python with the
`/usr` prefix, which does not see the venv, so the script puts the venv's
site-packages on `PYTHONPATH`.

Two tests are deselected: `testing/cffi0/test_ffi_backend.py::TestFFI::test_dlopen_handle`
and `testing/cffi1/test_re_python.py::test_dlopen_handle` call
`ffi.dlopen("dl")`, which resolves through `ctypes.util.find_library`.
That needs `/etc/ld.so.cache` or a `libdl.so` link, and the build
toolchain has neither (glibc installs only `libdl.so.2` and `libdl.a`).
