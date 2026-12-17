# system/i2c-tools

- Upstream: https://i2c.wiki.kernel.org/index.php/I2C_Tools (repository: https://git.kernel.org/pub/scm/utils/i2c-tools/i2c-tools.git)
- Releases: https://www.kernel.org/pub/software/utils/i2c-tools/
- Source: the kernel.org release directory.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/i2c-tools

## Build

As Arch: the tools plus `eeprog`, the shared libi2c (no static library),
the Perl scripts (decode-dimms, decode-vaio, ddcmon, decode-edid; hence
the `devel/perl` requirement). The py-smbus module is not built.

Arch's three extra files are written here: `i2c-tools.sysusers` creates
the `i2c` group, `45-i2c-tools.rules` gives it read-write access to
`/dev/i2c-*`, and `i2c-tools.modules` loads `i2c-dev` at boot. ddcutil
needs these to reach monitors over DDC/CI without root; users join the
`i2c` group.

## Accounts

The `i2c` group owns device nodes only (through udev), so it is not
listed in `docs/accounts.md`.

## Tests

The distribution has no test suite.
