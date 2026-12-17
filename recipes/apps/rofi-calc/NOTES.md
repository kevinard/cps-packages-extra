# apps/rofi-calc

- Upstream: https://github.com/svenstaro/rofi-calc
- Releases: https://github.com/svenstaro/rofi-calc/releases
- Source: GitHub's archive of the tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/rofi-calc

## Build

Meson, as Arch: the plugin `calc.so` goes to rofi's plugin directory
(`/usr/lib/rofi`, from `rofi.pc`). It links nothing from libqalculate:
it runs `qalc`, so the package requires `apps/libqalculate-tools`.

## Tests

None: the project has no test suite.
