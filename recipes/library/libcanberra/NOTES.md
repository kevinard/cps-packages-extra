# library/libcanberra

- Upstream: https://0pointer.net/lennart/projects/libcanberra/
  (git: https://git.0pointer.net/libcanberra.git)
- Releases: https://0pointer.de/lennart/projects/libcanberra/
- Source: the 0.30 release tarball from upstream's project page. Arch
  builds git master two commits later (`c0620e4`: a GTK 3 Wayland crash
  fix and a build fix); upstream never released them.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libcanberra

## Build

Arch's configure flags (dso backends, null driver, ALSA, no OSS), except
`--disable-pulse`, `--disable-gstreamer` and `--disable-tdb`: libpulse
(audio group), GStreamer and tdb are not published yet. Enable PulseAudio
with a revision bump once the audio group's libpulse exists; Arch then
also applies its multi-backend patch so ALSA stays a fallback. The GTK 2
module is off (`--disable-gtk`); GTK 3 is on.

Three packages: `library/libcanberra` (library and backends, requires the
freedesktop sound theme), `library/libcanberra-gtk3` (the GTK 3 library and
`canberra-gtk-module`), and `apps/libcanberra-tools` (`canberra-gtk-play`,
`canberra-boot` and its systemd units). The GNOME and GDM session sound
`.desktop` files are deleted, as Arch does: no installed theme has those
sounds. The tarball's prebuilt gtk-doc HTML is installed and shipped as
the `doc` facet.

## Tests

`make check` runs; upstream has no test programs in the default target.
