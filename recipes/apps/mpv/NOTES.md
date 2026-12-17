# apps/mpv

- Upstream: https://github.com/mpv-player/mpv
- Releases: https://github.com/mpv-player/mpv/releases
- Source: GitHub's tag archive.
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/multimedia/mpv.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/mpv

## Build

Meson builds the player and `library/mpv`. The laptop uses the Wayland
and Vulkan or EGL outputs, VA-API acceleration, and PipeWire audio. The
recipe also enables X11, ALSA, PulseAudio, JACK, OpenAL, and SDL2, and uses
LuaJIT for scripts. The man page is generated with Docutils.

## Tests

`meson test` runs upstream's unit tests with `tests=true`.

## Wayland-only

Built Wayland-only (`-Dx11=disabled -Dgl-x11=disabled`); dropped X11/VDPAU client libraries.
