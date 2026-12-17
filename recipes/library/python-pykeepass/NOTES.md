# library/python-pykeepass

- Upstream: https://github.com/libkeepass/pykeepass
- Releases: https://github.com/libkeepass/pykeepass/releases
- Source: GitHub's archive of the tag; the PyPI sdist leaves out
  `tests/`.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-pykeepass

## Tests

`python3 -m unittest tests.tests`, as Arch, against the installed
package; the OTP tests use `library/python-pyotp`.

`test_find_entries_by_otp` ends by parsing the fixture entry's `otpauth://`
URI with pyotp, whose 2.10 release rejects secrets under 80 bits; the
fixture's secret is shorter. The script deletes that assertion and keeps
the search checks before it. Upstream 4.2.0 still has it.
