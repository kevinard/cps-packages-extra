# library/wayfire

- Upstream: https://wayfire.org/ and https://github.com/WayfireWM/wayfire
- Releases: https://github.com/WayfireWM/wayfire/releases
- Source: the `wayfire-0.11.0.tar.xz` asset of the GitHub release.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/x/wayfire.html#wayfire.
  The recipe took the BLFS development book's changes (r13.1-712); see
  `docs/blfs-migration.md`.

The recipe publishes `library/wayfire` and `apps/wayfire`.
`apps/wayfire-plugins-extra` builds against it.

## Build

`library/wayfire` requires `devel/glm`: its installed headers include GLM,
so plugins built against it (`apps/wayfire-plugins-extra`) need it.

Meson uses the system wlroots (`library/wlroots`) and the bundled
wf-config, wf-json, wf-touch and wf-utils subprojects, with XWayland
support. `--wrap-mode=nofallback` keeps wf-json on the system yyjson
(`library/yyjson`) instead of its wrap. The release tarball also bundles
a wlroots subproject, which is not built.

The static helper archives (`libwftouch.a` and two plugin interface
archives) are removed after installation: only the in-tree plugins link
against them. The script installs `wayfire.ini` into `/usr/share/wayfire`
and the subprojects' MIT licenses next to Wayfire's.

canopa-linux took doctest, yyjson and wlroots from a VM fixture and
verified the source and test results with a VM-only script; the recipe
now takes them from the toolchain (`devel/doctest` for the tests).

## Tests

The unit tests of Wayfire, wf-config and wf-touch run with
`meson test`, including the headless protocol and Xwayland tests.
wf-config's locale test needs a locale whose decimal point is a comma,
so the script compiles `fr_FR.UTF-8` with `localedef` into the source
tree and points `LOCPATH` at it for the test run.
