# library/sane

- Upstream: http://www.sane-project.org/ (repository: https://gitlab.com/sane-project/backends)
- Releases: https://gitlab.com/sane-project/backends/-/releases
- Source: the release asset uploaded to the GitLab release (the tag
  archive would need autoreconf and autoconf-archive).
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/pst/sane.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/sane

## Build

Configured as Arch does (pthreads, no device locking, USB, Avahi, libcurl,
poppler-glib for the eSCL backend's PDF output, systemd), and the udev
rules and hwdb entries generated with `tools/sane-desc` as Arch does.
They tag supported scanners with `uaccess`, so no `scanner` group is
needed. Left out:

- the gphoto2 and v4l backends (cameras as scanners): libgphoto2 and
  libv4l are other groups' recipes and nothing here needs them; Arch's
  GCC 16 patch only touches the gphoto2 backend, so it is not needed;
- SNMP discovery (net-snmp is not in the tree) and parallel-port
  scanners (libieee1284 is not in the tree);
- Arch's `saned` socket units, `saned` account and udev ACL rule: the
  laptop does not share scanners. `saned` itself is installed.

`/usr/share/sane` holds only the empty firmware directories that
`make install` creates for the artec_eplus48u, epjitsu, gt68xx and
snapscan backends (users copy the vendor firmware
there), so the template lists them as `dir` actions.

`/etc/sane.d` holds the backend configuration and `dll.conf`; SANE reads
no other location, so it is shipped there as preserved configuration.

The recipe publishes `library/sane` (`libsane`, the backends in
`/usr/lib/sane`, configuration, udev rules, headers, `sane-config` in
`devel`, backend man pages) and `apps/sane` (`scanimage`,
`sane-find-scanner`, `gamma4scanimage`, `umax_pp`, `saned`).

## Tests

`make check` runs the sanei unit tests and the genesys backend tests,
except `sanei_usb_test`: it asserts that `sanei_usb_init` brings up
libusb, which needs usbfs (`/dev/bus/usb`) and sysfs, and the build
sandbox has neither.
