# library/python-pycryptodomex

- Upstream: https://www.pycryptodome.org/ (repository: https://github.com/Legrandin/pycryptodome)
- Releases: https://pypi.org/project/pycryptodomex/
- Source: the PyPI sdist (Arch uses the `vX.Yx` tag archive; same code).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-pycryptodomex

## Build

setuptools. The `x` distribution installs under the `Cryptodome`
namespace, so it never collides with PyCrypto or pycryptodome.

## Tests

`python3 -m Cryptodome.SelfTest`, upstream's suite, which ships inside
the package; it runs from `/` so the source tree is not imported.

## License

`LICENSE.rst`: BSD-2-Clause, with parts in the public domain (Unlicense).
