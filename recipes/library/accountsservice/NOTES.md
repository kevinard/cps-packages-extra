# library/accountsservice

- Upstream: https://gitlab.freedesktop.org/accountsservice/accountsservice
- Releases: https://gitlab.freedesktop.org/accountsservice/accountsservice/-/tags
- Source: GitLab tag archive (upstream publishes no release tarball).
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/gnome/accountsservice.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/accountsservice

## Build

Meson with Arch's `admin_group=wheel`. Two packages: `library/accountsservice`
(libaccountsservice, its typelib, GIR and Vala bindings, D-Bus interface XML)
and `system/accountsservice` (accounts-daemon, its unit, D-Bus activation and
policy, polkit actions, user templates, translations).

The daemon runs `/usr/sbin/useradd`, `usermod`, `userdel` and `chpasswd`
(shadow); `/usr/sbin` is the filesystem package's link to `bin`.

`/var/lib/AccountsService/{users,icons}` come from tmpfiles.d instead of the
install script. `/usr/share/accountsservice/interfaces` ships empty because
the unit lists it in `ReadOnlyPaths=`.

No manual pages or API docs: `docbook=true` needs xmlto, which is not in the
tree.

## Tests

`meson test`: the Python suites run the daemon and library against
python-dbusmock with mocklibc (the wrap's tarball is in
`subprojects/packagecache`, so no download). The `daemon` suite starts
`accounts-daemon`, which needs `build/sandbox`'s `/etc/machine-id`.
`test_languages` runs the daemon under `LC_ALL=en_IE.UTF-8`, so the script
compiles that locale into `/build/locale` and points `LOCPATH` at it.

## Workarounds

- The `check-format` test is removed from `tests/meson.build`: it is a
  source style check that needs uncrustify (Arch patches it out too).
