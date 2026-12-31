# system/cloud-init

- Upstream: https://github.com/canonical/cloud-init
- Releases: https://github.com/canonical/cloud-init/releases
- Source: GitHub's archive of the tag (the release has no tarball).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/cloud-init

Sets up a cloud server at first boot from its provider's metadata and the
user data its owner typed in, including `#cloud-config` files. It is optional:
Canopa's own first-boot setup uses systemd's metadata client and credentials
instead (cps-packages#112). Don't install both on one image: each creates a
default user and sets the hostname and SSH keys.

## Distribution

cloud-init does not know Canopa, so `cloud-init-26.2.1-canopa.patch` adds it,
written to go upstream the way AOSC OS was added:

- `cloudinit/distros/canopa.py` builds on the Arch Linux class for hostnames
  (`hostnamectl`), time zones and users. It installs and upgrades packages
  with `cps install --yes` and `cps upgrade --yes`: names have their category
  (`apps/htop`), and a version follows an `@`. When an upgrade stages a new
  boot, it writes `/run/reboot-needed`, which `package_reboot_if_required`
  looks for. `package_update` does nothing: cps refreshes the catalogs
  itself.
- The locale is `LANG` in `/etc/locale.conf`, `C.UTF-8` by default. glibc
  ships compiled locales and no `locale-gen`, so a locale that isn't in
  `/usr/lib/locale` is left unset, with a warning.
- `cloud.cfg` for Canopa: the default user `canopa` in `wheel`, with `sudo`
  and no password; systemd-networkd or NetworkManager for the network;
  dhcpcd for the early network.
- `ntp` writes its servers to `/etc/chrony/sources.d/canopa.sources`, which
  replaces Canopa's NTS servers, and restarts `chronyd-restricted.service`.
  Without servers or pools it changes nothing. That unit is a client only,
  so `peers` and `allow` are left out.
- `ca_certs` adds each certificate with p11-kit's `trust anchor --store`,
  which rebuilds the bundles. `remove_defaults` only warns. Two bugs of
  cps-packages stop it from working yet. make-ca reads the warning that
  OpenSSL 4 prints on standard output for a certificate with trust settings
  as its hash, and writes an anchor that p11-kit rejects. And
  `system/ca-certificates` doesn't preserve `/etc`, so once make-ca has
  rebuilt the bundles, `cps install` refuses to change the running system.

`tools/render-template` would read the build machine's `/etc/os-release`; the
script makes it render for Canopa regardless. The upstream patch has not been
sent: cloud-init asks its contributors to sign Canonical's licence agreement.

What does not work on Canopa: the `keyboard` key, which the patch leaves out,
and the modules for other distributions' package managers (`apt`, `snap`,
`yum_add_repo` and others).

## Services

The units declare `preset`, and Canopa's presets disable them.
`system/canopa-cloud-init` enables them: it is the role for cloud images that
use cloud-init.

They are wanted by `cloud-init.target`, which `cloud-init-generator` only
starts when `ds-identify` finds a data source, so they do nothing on other
machines.

cloud-init talks to the metadata service itself. With systemd's
`systemd.imds.network=locked` it can't, so that option must stay off (it is
`unlocked` by default). The data sources that start before the network (AWS,
Azure, Google Cloud, Hetzner, OpenStack, Oracle, Scaleway, Vultr) run
`system/dhcpcd` once to reach it.

## Build

meson, as Arch. `bash-completion` is not packaged, so meson is told not to
look for it and the script installs the completion itself. The script then
checks that the installed configuration selects the Canopa distribution class
and the `canopa` user.

The stage units start each stage of cloud-init's single process through a
Unix socket with OpenBSD's `nc -U`, and Canopa packages no netcat. Upstream
suggests Python instead (`doc/rtd/reference/breaking_changes.rst`), so
`stage-socket` takes its place: it sends `start` and copies the reply, which
the unit runs. Without it, the stages never start and cloud-init does
nothing.

## Tests

pytest runs `tests/unittests`, the patch's tests included, in parallel with
pytest-xdist; shadow's `passwd` and `usermod` are in the toolchain for the user
tests. Skipped: `TestParseCILogLine::test_parse_logline_returns_event_for_amazon_linux_2_line`.
The test computes its expected value with `strptime` on a date without a
year, which Python 3.15 refuses. `cloud-init analyze` itself adds the year
before parsing.
