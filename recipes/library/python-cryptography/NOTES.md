# library/python-cryptography

- Upstream: https://github.com/pyca/cryptography
- Releases: https://pypi.org/project/cryptography/
- Source: PyPI, for both `cryptography` and `cryptography_vectors`

Written for this tree for `system/stunnel`, whose test harness imports
it; no book page.

## Build

maturin (`devel/maturin`) builds the Rust extension with PyO3 against
the tree's OpenSSL, and the cffi bindings with `library/python-cffi`.
The crates come from `cryptography-51.0.0-vendor.tar.gz`, which
`sources.sh` writes with `tools/cargo-vendor.sh` from `Cargo.lock`;
Cargo runs offline, and maturin passes `--locked`
(`[tool.maturin] locked = true`).

## Tests

Both of upstream's test sessions run (`noxfile.py`):

- `rust`: `cargo test --all` runs the workspace crates' tests.
- `tests`: pytest runs `tests/` against the built wheel in a venv, with
  the vectors importable. `cryptography_vectors` is a second source and
  is never installed: its sdist builds with uv_build, which the tree does
  not package, and nothing but these tests uses it. The test group's
  pytest-benchmark (`--benchmark-disable` is in the pytest options),
  pretend and certifi are in the toolchain; pytest-cov and pytest-xdist
  only add coverage and parallelism.

Results: the cargo tests pass (108), and pytest passes 4620 tests with
197 skips. The Wycheproof and x509-limbo tests skip themselves: they need checkouts
of those projects' test vectors (`--wycheproof-root`,
`--x509-limbo-root`), which upstream's CI clones separately.

## License

cryptography is `Apache-2.0 OR BSD-3-Clause`. The extension links the
vendored crates statically, so the script installs the license files of
the crates built for it (`cargo tree -e normal` of
`src/rust/Cargo.toml`) under
`usr/share/licenses/cryptography/vendor/CRATE/`.

The expression is the AND of every built crate's license, reduced where
a crate's choice already contains a license another crate requires:
asn1 needs BSD-3-Clause and openssl Apache-2.0, which together absorb
cryptography's own `Apache-2.0 OR BSD-3-Clause`; openssl-sys and pem add
MIT, and unicode-ident Unicode-3.0.
