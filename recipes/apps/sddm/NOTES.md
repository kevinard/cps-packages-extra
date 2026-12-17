# apps/sddm

- Upstream: https://github.com/sddm/sddm
- Releases: https://github.com/sddm/sddm/releases
- Source: GitHub's archive of the release tag.
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/x/sddm.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/sddm

## Build

Arch's options, Qt 6 only: Arch also builds a Qt 5 greeter for Qt 5
themes, which needs the whole Qt 5 QML stack. Man pages are built with
`rst2man` (`library/python-docutils`). `CMAKE_POLICY_VERSION_MINIMUM=3.5`
replaces Arch's cherry-pick of upstream commit 228778c2 (CMake 4 refuses
`cmake_minimum_required(VERSION 3.4)`). `UID_MIN` and `UID_MAX` are
shadow's defaults, passed in: otherwise CMake reads them from the build
machine's `/etc/login.defs`. Defaults go to
`/usr/lib/sddm/sddm.conf.d/default.conf` (from `sddm --example-config`,
with Arch's `DefaultPath` and no virtual keyboard), so `/etc/sddm.conf` is
not shipped.

The PAM services are BLFS's (`sddm.pam`, `sddm-autologin.pam`,
`sddm-greeter.pam`, installed under `/etc/pam.d`, preserved):
upstream's include Arch's `system-login` and `system-local-login`, which
this tree's Linux-PAM does not provide.

The package runs the X11 greeter by default, so it requires
`apps/xorg-server` and `apps/xauth`, and a font.

## Workarounds

The `sddm` greeter account comes from `usr/lib/sysusers.d/sddm.conf`,
declared with `sysusers`. Its home `/var/lib/sddm` is created by upstream's
`usr/lib/tmpfiles.d/sddm.conf` at boot; that file also has `r!` and `X`
rules, so it is shipped but not declared with `tmpfiles`. The account owns
no packaged file, so it is not in `docs/accounts.md`.

## Tests

ctest runs the configuration, session and QML theme config tests
offscreen.

## Wayland-only

Wayland-only manifest: dropped `apps/xorg-server` and `apps/xauth` runtime requirements.
