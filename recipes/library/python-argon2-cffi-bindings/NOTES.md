# library/python-argon2-cffi-bindings

- Upstream: https://github.com/hynek/argon2-cffi-bindings
- Releases: https://pypi.org/project/argon2-cffi-bindings/
- Source: the PyPI sdist, which carries the tests and the generated CFFI
  source.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-argon2-cffi-bindings

## Build

scikit-build-core stages the extension in its own wheel directory.
The wheel build clears CPS's `DESTDIR` so CMake installs it there.

scikit-build-core (`library/python-scikit-build-core`) runs CMake on the
pre-generated `_ffi.c`. `ARGON2_CFFI_USE_SYSTEM=1` links the system
`libargon2` from `library/argon2`, as Arch does, instead of the copy in
`extras/libargon2`.

## Tests

`pytest` runs the suite against the installed module.
