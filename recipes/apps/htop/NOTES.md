# apps/htop

- Upstream: https://htop.dev/ (repository: https://github.com/htop-dev/htop)
- Releases: https://github.com/htop-dev/htop/releases
- Source: the release asset of the `3.5.3` tag (`configure` generated).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/htop

## Build

Configured as Arch does: CPU affinity, capabilities (libcap), delay
accounting (libnl), OpenVZ and VServer columns, lm-sensors temperatures
(loaded with dlopen at run time), Unicode.

## Tests

`make check` (upstream has no tests beyond building; it passes when the
build does).
