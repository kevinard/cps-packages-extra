# system/sysstat

- Upstream: https://sysstat.github.io/
- Releases: https://sysstat.github.io/versions.html
- Source: the project's `sysstat-packages` download area on GitHub Pages
- Book: BLFS 13.1-systemd, sysstat. The version follows the BLFS development book (r13.1-712); see `docs/blfs-migration.md`.

## Build

Since 12.8.0, `make install` also installs the systemd units, timers and sleep hook. The recipe names the unit and sleep directories because `systemd.pc` is not in the toolchain, and passes `--enable-copy-only` so the install does not run `systemctl enable`. It deletes the `Also=` lines from `sysstat.service`; the reason is not recorded. `/var/log/sa` comes from a `tmpfiles.d` file instead of the staged `/var` tree.

## Tests

None. The book states that the test suite does not work.
