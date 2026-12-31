# library/python-passlib

- Upstream: https://github.com/notypecheck/passlib
- Releases: https://pypi.org/project/passlib/
- Source: the PyPI sdist.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-passlib

Written for `system/cloud-init`. Python 3.13 removed the `crypt` module, and
cloud-init's Azure data source falls back to passlib to hash the password an
Azure server is created with.

The original passlib stopped at 1.7.4 in 2020. Its fork libpass took over the
`passlib` name on PyPI with 1.9.5; the `libpass` project there is now an
empty package that requires it. This recipe uses the `passlib` name.

## Build

hatchling. The optional backends (argon2-cffi, bcrypt, cryptography for TOTP)
are not required: SHA-512 crypt, which cloud-init uses, is built in. yescrypt
uses libxcrypt through ctypes when it is installed.

## Tests

The suite, against the installed copy, then a check that SHA-512 crypt hashes
and verifies. argon2-cffi is in the toolchain for the tests of its backend.
Left out:

- `test_handlers_bcrypt.py`, which imports bcrypt: the trees don't package
  it. Three tests expect it too: `TestHtpasswdFile::test_check_password` and
  `test_set_password_default_scheme_alias[portable-portable]` (htpasswd's
  default scheme is bcrypt), and `RegistryTest::test_handlers`, which imports
  every handler.
- `AppWalletTest::test_decrypt_key_needs_recrypt` and
  `test_encrypt_cost_timing`, which need cryptography for TOTP's AES and
  fail without it instead of skipping. `library/python-cryptography` doesn't
  build at the moment.

The Django tests skip themselves.
