# system/canopa-cloud-init

The role for cloud images that set themselves up with cloud-init: it goes on
top of `system/canopa-server`, and its preset enables cloud-init's five
stages. It excludes `system/canopa-cloud`, Canopa's own first-boot setup:
both create the default user `canopa` and set the hostname and SSH keys.

The image needs the kernel option `systemd.firstboot=no`, as with
`system/canopa-cloud`: otherwise the first boot stops at a console prompt.

cloud-init only runs when `ds-identify` finds a data source, so the image
boots as a plain server elsewhere. On a provider, it reads the metadata
service itself: if systemd is ever built with `-Dimds-network=locked`, such
an image needs `systemd.imds.network=unlocked` on the kernel command line.

## Tests

Checked in QEMU with a stand-in for Hetzner's metadata service, in
cloud-init's format, on `system/canopa-server` with `system/canopa-vm-guest`:

- the hostname, the provider's SSH key for `canopa` and `sudo` without a
  password;
- from user data: a second user with her key, the locale (`fr_FR.UTF-8`), the
  time zone, NTP servers, `write_files`, `runcmd`, and `packages` with
  `package_upgrade` (`cps install` and `cps upgrade`);
- a second boot keeps local changes and runs nothing again;
- a machine without a provider sends no request and boots in about 15
  seconds.

`ca_certs` works with cps-packages#115 (tested on its packages: TLS verifies
a leaf the added CA signed). No real provider has been tried.
