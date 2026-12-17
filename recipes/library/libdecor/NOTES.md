# library/libdecor

- Upstream: https://gitlab.freedesktop.org/libdecor/libdecor
- Releases: https://gitlab.freedesktop.org/libdecor/libdecor/-/tags
- Source: GitLab's archive of the `0.2.5` tag (upstream's release
  location).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libdecor

## Build

Arch's configuration (`-D demo=false`, D-Bus cursor settings, GTK plugin).
Arch ships the GTK plugin in the same package with GTK 3 as an optional
dependency; here the ELF dependencies are generated, so the plugin goes
into its own package, `library/libdecor-gtk`, and `library/libdecor`
(library and Cairo plugin) does not pull in GTK 3. libdecor picks the
best plugin it finds at run time.

## Tests

None: upstream has no test suite.
