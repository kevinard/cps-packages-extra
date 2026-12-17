# apps/waybar

- Upstream: https://github.com/Alexays/Waybar
- Releases: https://github.com/Alexays/Waybar/releases
- Source: GitHub's archive of the tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/waybar

## Build

Meson as Arch: `--auto-features=enabled`, C++20, experimental modules,
tests. Every optional module whose library the tree has (or another group
is adding) is on: PipeWire, WirePlumber, PulseAudio and JACK (through
PipeWire's `jack.pc`), MPRIS (playerctl), UPower, logind, network
(libnl), WWAN (ModemManager's libmm-glib), tray (libdbusmenu-gtk3),
backlight and keyboard state (udev, libevdev, libinput). Turned off:
`cava` (as Arch), `mpd` (libmpdclient is a skip), `sndio` (a skip for
the media group) and `gps` (gpsd is in no group's list).

`--sysconfdir=/usr/share` puts the default `config.jsonc` and
`style.css` in `/usr/share/xdg/waybar`: Waybar searches
`$XDG_CONFIG_HOME/waybar`, `~/.config/waybar`, `~/waybar`,
`/etc/xdg/waybar` and then `SYSCONFDIR/xdg/waybar`, so the defaults stay
under `/usr` and `/etc/xdg/waybar` still overrides them. Arch installs
them to `/etc/xdg/waybar` as backup files.

## Tests

`meson test --suite waybar` runs the Catch2 unit tests, as Arch, except the
`[netlink]` case: `genl_connect` opens a `NETLINK_GENERIC` socket, and the
build sandbox allows only `NETLINK_ROUTE` (`socket:netlink-route`).
