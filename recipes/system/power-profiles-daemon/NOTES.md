# system/power-profiles-daemon

- Upstream: https://gitlab.freedesktop.org/upower/power-profiles-daemon
- Releases: https://gitlab.freedesktop.org/upower/power-profiles-daemon/-/releases
- Source: GitLab's archive of the `0.30` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/power-profiles-daemon

## Build

Meson with Arch's options: daemon in `/usr/lib`, `--sysconfdir=/usr/share`,
zsh completion. Two differences:

- No bash completion: it installs to the directory that
  `bash-completion.pc` names, and bash-completion is not packaged.
- No `powerprofilesctl.1`: it is generated with argparse-manpage, which
  is not packaged.

`powerprofilesctl` is Python and imports `gi`, so the package requires
`devel/python` and `library/python-gobject` (an optional dependency in
Arch).

`power-profiles-daemon.service` declares `preset`. Its state is in
`StateDirectory=power-profiles-daemon`.

## Conflicts

- `system/tlp-pd` (from `system/tlp`) claims the same D-Bus names and
  ships the same D-Bus policy and activation files, so the manifest
  declares `exclude "system/tlp-pd"`, as Arch's tlp-pd conflicts with
  power-profiles-daemon.
- `system/tlp` itself can be installed beside it. The unit carries
  upstream's `Conflicts=tlp.service` (and tuned, auto-cpufreq,
  system76-power), so only one of the two runs; which one is enabled is
  the preset policy's choice.
- `system/thermald` does not conflict: upstream's README calls it
  complementary, and Arch declares nothing.

## Tests

`meson test`: each case of `tests/integration_test.py` runs the daemon
under umockdev against a private system bus from python-dbusmock. All 126
pass. pylint is not packaged, so the lint tests are off
(`-Dpylint=disabled`).
