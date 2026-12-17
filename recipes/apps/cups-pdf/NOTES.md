# apps/cups-pdf

- Upstream: https://www.cups-pdf.de/
- Releases: https://www.cups-pdf.de/download.shtml
- Source: the project's download server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/cups-pdf

## Build

Upstream has no build system: one `gcc` call, as Arch does, with
`--build-id` for CPS's debug split. The backend is installed mode 0700 so
CUPS runs it as root. The configuration stays upstream's: output under
`/var/spool/cups-pdf/${USER}`, group `lp` (Arch switches it to its
`cups` group; here `lp` exists from systemd's `basic.conf` and the cups
account is a member). `cups-pdf.conf` lives in `/etc/cups`, the only
place the backend reads it.

## Tests

None: the package has no test suite.

## Workarounds

`/var/spool/cups-pdf` comes from `cups-pdf-tmpfiles.conf`.
