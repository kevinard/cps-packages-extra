# library/gst-plugins-bad

- Upstream: https://gitlab.freedesktop.org/gstreamer/gstreamer (subproject
  `gst-plugins-bad`)
- Releases: https://gstreamer.freedesktop.org/src/gst-plugins-bad/
- Source: GStreamer's release server.
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/multimedia/gst10-plugins-bad.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/gstreamer
  (`gst-plugins-bad-libs`, `gst-plugins-bad`, `gst-plugin-va`)

## Build

Features stay on `auto`. The script enables the external plugins this
tree has dependencies for, so a missing one fails the configure step:
VA-API (`va`, the Intel hardware codec path on this laptop), Vulkan,
Wayland, KMS, GL, V4L2 stateless codecs, WebRTC (libnice, libsrtp, DTLS
with OpenSSL, internal usrsctp), the Bluetooth A2DP codecs (`bluez`,
SBC, LDAC, aptX through libfreeaptx, LC3), adaptive streaming (DASH,
HLS with OpenSSL, Smooth Streaming), AAC (faac, faad2, fdk-aac), AV1
(aom), subtitles (libass, TTML), LV2 (lilv), DTS (libdca), WebRTC DSP
(webrtc-audio-processing 1.x), and more.

Disabled, as in Arch or because the dependency is not in the tree:
the vendor SDK plugins (AJA, AMF, NVIDIA SDKs, Intel MSDK/QSV, HIP),
Android/Windows/Apple back ends, `gtk3`, `wpe`, `chromaprint`, `dc1394`,
`flite`, `fluidsynth`, `gme`, `ladspa`, `microdns`, mjpegtools
(`mpeg2enc`, `mplex`), `musepack`, `openexr`, `openh264`, `spandsp`,
SVT encoders, `teletext`, ML plugins (`onnx`, `opencv`, `tflite`), `x265`,
`zbar`, `zxing`, LCEVC. `x265`, `svtav1` and `openexr` can be enabled
once the media group publishes them.

Arch splits the libraries from the plugins and ships the VA plugin
separately. Here `library/gst-plugins-bad` holds all libraries and
plugins and `apps/gst-plugins-bad` holds `gst-transcoder-1.0`.

## Tests

`meson test` runs with timeouts multiplied by 5. Network element tests
serve on loopback and libnice enumerates interfaces (`socket:inet`,
`socket:inet6`, `socket:netlink-route`). `library/gst-plugins-good` is in
the toolchain for the elements the `rtpsrc`, `rtpsink`, `srtp` and
`webrtcbin` tests build pipelines from (`rtpbin`, `udpsrc`...), and
`apps/dejavu-fonts` gives `assrender` a font to draw its subtitles with.
All 116 tests run; none is skipped.

## Wayland-only

Built Wayland-only (`-Dx11=disabled`); dropped `library/libx11` and `library/libxcb`.
