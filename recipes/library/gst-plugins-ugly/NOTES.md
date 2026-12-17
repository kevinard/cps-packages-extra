# library/gst-plugins-ugly

- Upstream: https://gitlab.freedesktop.org/gstreamer/gstreamer (subproject
  `gst-plugins-ugly`)
- Releases: https://gstreamer.freedesktop.org/src/gst-plugins-ugly/
- Source: GStreamer's release server.
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/multimedia/gst10-plugins-ugly.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/gstreamer
  (`gst-plugins-ugly`)

## Build

`-Dgpl=enabled` (as Arch) for the GPL plugins (x264, A52, mpeg2dec,
cdio, dvdread), which are enabled explicitly. `sidplay` is disabled, as
in Arch.

## Tests

`meson test` runs with timeouts multiplied by 5.
