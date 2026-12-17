# apps/hyprpolkitagent

- Upstream: https://github.com/hyprwm/hyprpolkitagent
- Releases: https://github.com/hyprwm/hyprpolkitagent/releases
- Source: GitHub's archive of the release tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/hyprpolkitagent

## Build

Since 0.2.0 the agent is built on hyprtoolkit and sdbus-c++ and talks to
polkit itself; it no longer uses Qt or polkit-qt6 (Arch's `depends` still
lists them). The binary goes to `/usr/lib/hyprpolkitagent`, as Arch does,
with a systemd user unit and a D-Bus activation file. It requires
`system/polkit` for polkitd and `polkit-agent-helper-1`.

`devel/wayland-protocols` is in the toolchain only for `pkg-config`:
`hyprtoolkit.pc` lists it in `Requires.private`, and while it is missing
`pkg-config` fails for the whole module list, so CMake gets no include flags
at all and the build stops at hyprutils' `#include <pixman.h>`.

## Tests

Upstream has no test suite.
