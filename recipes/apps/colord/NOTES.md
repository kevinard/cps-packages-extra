# apps/colord

- Upstream: https://github.com/hughsie/colord
- Releases: https://www.freedesktop.org/software/colord/releases/
- Source: freedesktop.org's release directory.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/colord

## Build

Arch's configuration with `-D daemon_user=colord`, minus what the tree
lacks: `print_profiles` and `libcolordcompat` (both for ArgyllCMS), SANE,
bash completion. The gtk-doc reference is off.

The man pages are DocBook 5, and `man/meson.build` asks for the
namespaced stylesheets (`docbook-xsl-ns`). The tree's `devel/docbook-xsl`
is the non-namespaced build, which strips the DocBook 5 namespace before
transforming, so the script points the stylesheet URI at it.

Arch's split: `apps/colord` (the daemon, `colormgr` and the profile tools,
sensor plugins, libcolorhug, the polkit policy, D-Bus and systemd units,
udev rules, profiles) and `library/libcolord` (the client library GTK
uses for printing). The daemon package's template names its paths one by one so that
no rule overlaps `library/libcolord`'s.

Arch patches the `colord` account to be locked; this recipe ships
upstream's `sysusers.d` file unchanged.

## Workarounds

The daemon keeps its database in `/var/lib/colord`. The meson install
script creates that directory under `DESTDIR`; the script deletes it. The
unit's `StateDirectory=colord` and upstream's tmpfiles.d `colord.conf`
create it at boot. `colord.conf` is shipped but not declared with
`tmpfiles`, because it has a `Z` (recursive chown) rule, which CPS does
not run at install time; systemd-tmpfiles applies it at boot.

The new `colord` account (`colord-sysusers.conf`, declared with
`sysusers`) owns only state under `/var`, so it does not go into
docs/accounts.md.

## Tests

`meson test` runs the library and daemon self tests. `colord-test-daemon`
skips itself (exit 77) without a running colord on the system bus.
`/colord/edid` is removed from `cd-test-private.c`: it resolves EDID
vendor names through udev's `hwdb.bin`, which systemd's hwdb trigger
builds on installed systems and toolchains do not have. `/colord/icc-store`
only accepts files whose content type is an ICC profile, which GIO reads
from shared-mime-info's database, another trigger output: the tests run
with a private database built by `update-mime-database`
(`system/shared-mime-info`).
