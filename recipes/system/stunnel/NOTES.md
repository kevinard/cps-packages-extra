# system/stunnel

- Upstream: https://www.stunnel.org/
- Releases: https://www.stunnel.org/downloads.html
- Source: upstream download directory
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/postlfs/stunnel.html

## Build

The `stunnel` account (UID and GID 51) comes from a shipped `sysusers.d` file and `/var/lib/stunnel` from a `tmpfiles.d` file, both declared in the manifest, instead of the host `useradd` and `chown` the import carried (see `docs/accounts.md`). The service ships disabled through `90-canopa-stunnel.preset`. The default `/etc/stunnel/stunnel.conf` has no active service and expects a host certificate at `/etc/stunnel/stunnel.pem`; certificates are host secrets, so none is shipped.

## Tests

`make check` generates test certificates with `openssl` and runs
`tests/maketest.py`, which starts stunnel against Python peers and an
OCSP responder on loopback and checks the logs of each plugin in
`tests/plugins/`. The harness needs Python's `cryptography`
(`library/python-cryptography`). Results: 62 succeeded, 4 skipped. The
skipped ones are the four FIPS-mode tests, which the harness skips
because the OpenSSL build has no FIPS provider.
