# apps/mesa-utils

- Upstream: https://gitlab.freedesktop.org/mesa/demos
- Releases: https://archive.mesa3d.org/demos/
- Source: Mesa's release server (`mesa.freedesktop.org/archive` redirects
  there through plain HTTP).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/mesa-demos
  (the `mesa-utils` split)

## Build

The laptop runs Arch's `mesa-utils`, not `mesa-demos`, so the recipe
builds only that half: the info tools (`glxinfo`, `eglinfo`, `es2_info`),
the gears and triangle programs for X11, Wayland and KMS, and `vkgears`.
The hundred-odd GLUT demos are not built (`-Dglut=disabled`), so the
recipe needs neither freeglut nor Arch's data-file patch. GLES1 and
OSMesa are off as in Arch. The script installs the same file list as
Arch's `package_mesa-utils`.

The Wayland programs need libdecor (`library/libdecor`, from the gtk
group): mesa-demos requires it whenever Wayland is enabled.

The source has no license file. The script installs glxinfo's MIT notice
as the package license; the other utilities carry MIT or the same notice.

## Tests

Upstream has none.
