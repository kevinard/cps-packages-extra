# apps/sound-theme-freedesktop

- Upstream:
  https://www.freedesktop.org/wiki/Specifications/sound-theme-spec/
- Releases: https://people.freedesktop.org/~mccann/dist/
- Source: the maintainer's directory on people.freedesktop.org.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/multimedia/sound-theme-freedesktop.html

## Build

The toolchain requests `devel/intltool`, which `configure` needs.

`COPYING` is empty; `README` names `CREDITS` as the per-sound license
record, so the package ships those two as its license files. The script
checks that `COPYING` is still empty.

## Tests

None: the package has no test suite.

## License

From `CREDITS`: GPL-2.0-or-later (ALSA and Ekiga sounds), GPL-2.0-only
(Pidgin sounds), CC-BY-3.0 (Berklee samples) and CC-BY-SA for the rest.
`CREDITS` gives no CC-BY-SA version; `CC-BY-SA-3.0` follows Fedora's
label for the same release.
