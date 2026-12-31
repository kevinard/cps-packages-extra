# library/python-rpds-py

- Upstream: https://github.com/crate-py/rpds
- Releases: https://pypi.org/project/rpds-py/
- Source: the PyPI sdist.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-rpds-py

Written for `library/python-referencing` and `library/python-jsonschema`.

## Build

maturin (`devel/maturin`) builds the PyO3 extension. The crates come from
`rpds_py-2026.12.2-vendor.tar.gz`, which `sources.sh` writes with
`tools/cargo-vendor.sh` from `Cargo.lock`. Cargo runs offline, and
`MATURIN_PEP517_ARGS=--locked` keeps it to the lock file.

## Tests

pytest runs `tests` against the installed extension.

## License

rpds-py is MIT. The extension links the vendored crates statically, so the
script installs the license files of the crates built for it
(`cargo tree -e normal`) under `usr/share/licenses/python-rpds-py/vendor/`.
