# library/hyprtoolkit

- Upstream: https://github.com/hyprwm/hyprtoolkit
- Releases: https://github.com/hyprwm/hyprtoolkit/releases
- Source: GitHub's archive of the release tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/hyprtoolkit

## Build

CMake, as Arch. The tree's Mesa is built without GLVND, so there is no
`libOpenGL` and CMake defines no `OpenGL::OpenGL`; the `sed` links
`OpenGL::GLES3` instead, the API hyprtoolkit renders with. The optional
`libinotify` check is for the BSDs; on Linux `sys/inotify.h` is found.

## Tests

Upstream builds its GoogleTest unit tests (`hyprtoolkit_tests`,
`embeddedRendererTest`) only with `CMAKE_BUILD_TYPE=Debug`, so the script
configures a second Debug tree for them and runs them with `ctest`. The
keyboard tests compile an XKB keymap (`system/xkeyboard-config`), and the
text layout tests measure glyphs (`apps/dejavu-fonts`). The demo
windows that the same option builds need a Wayland compositor and are not
built.
