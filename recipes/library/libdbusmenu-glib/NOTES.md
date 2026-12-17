# library/libdbusmenu-glib

- Upstream: https://launchpad.net/libdbusmenu
- Releases: https://launchpad.net/libdbusmenu/+download
- Source: Launchpad's download of the 16.04.0 release, upstream's last
  tarball. Arch builds Debian's `18.10.20180917~bzr492` snapshot of the
  bzr branch instead; upstream never released it, so this recipe takes
  the release.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libdbusmenu

## Build

Arch's configuration: `--with-gtk=3 --disable-dumper --disable-tests`, no
gtk-doc. The tarball ships prebuilt API HTML, which `make install` copies to
`/usr/share/gtk-doc/html` anyway; each template collects its own as the
`doc` facet. The recipe publishes Arch's split: `library/libdbusmenu-glib`
and `library/libdbusmenu-gtk3` (waybar's tray). The `sed` drops `-Werror`
from the library and tool Makefiles: the 2016 sources warn with current
GCC and GLib. intltool and Perl's XML::Parser are needed by `configure`.
`configure.ac` defines the `HAVE_VALGRIND` Automake conditional only
inside its tests branch, so with `--disable-tests` the release's
`configure` aborts ("conditional was never defined"); the script presets
the conditional's variables to false. `dbusmenu-bench`, a developer
benchmark that `make install` always installs, and its README are removed. `libdbusmenu-gtk/Makefile.am`
installs its headers twice (the GTK 2 and GTK 3 variables name the same
directory), so a parallel `make install` fails with "File exists"; the
install runs with `-j1`.

## Tests

Not run, as in Arch: the suite needs `dbus-test-runner`, which is not in
the tree, and `--enable-tests` adds it as a configure requirement.
