# apps/ipp-usb

- Upstream: https://github.com/OpenPrinting/ipp-usb
- Releases: https://github.com/OpenPrinting/ipp-usb/releases
- Source: GitHub's archive of the `0.9.34` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/ipp-usb

## Build

Upstream ships its modules in `vendor/`. `go build` runs with the Makefile's tag (`nethttpomithttp2`) but not its `-s -w`, with external linking for CPS's build IDs; cgo links Avahi and libusb. The binary goes to `/usr/bin` and the unit's `ExecStart` is rewritten to match, as Arch's `systemd-service.patch` does; Arch's `[Install]` section is left out, since the udev rule starts the unit. `ipp-usb.conf` is not installed in `/etc`: ipp-usb runs on its defaults when the file is missing, and the commented default goes to `/usr/share/doc/ipp-usb`. The man page ships prebuilt.

## Tests

`go test` runs the package tests.

## License

ipp-usb is BSD-2-Clause, goipp BSD-2-Clause and Go BSD-3-Clause; the vendored license files go under `usr/share/licenses/ipp-usb/vendor/`.

## Workarounds

ipp-usb keeps its lock, control socket and device state in `/var/ipp-usb`
and its logs in `/var/log/ipp-usb`; `ipp-usb.conf` (tmpfiles.d) creates
them.
