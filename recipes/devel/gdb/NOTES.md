# devel/gdb

- Upstream: https://www.gnu.org/software/gdb/
- Releases: https://ftp.gnu.org/gnu/gdb/
- Source: GNU FTP release tarball, plus `gdb-18.1-fix-crashes.patch`
  (upstream commit 341175e096b4, the fix for PR 34707, as Arch applies it).
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/general/gdb.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/gdb

## Build

Arch's configure flags (all targets, TUI, system readline, Python), in one
package: Arch's gdb-common split (the data directory) only serves its
multiarch packaging. Only `gdb/` and `gdbserver/` are installed; the
top-level install would also ship binutils' libraries.

Dropped: Guile scripting and GNU Source-highlight (neither is in the tree;
GDB then highlights source with Python's Pygments when that is installed),
xxhash (a hashing speedup, not published yet), and debuginfod (needs
elfutils' libdebuginfod, and there is no debuginfod server for this tree's
packages).

GDB reads `/etc/gdb/gdbinit` when it exists; no file is shipped.

## Tests

Not run. The DejaGnu suite runs for hours, needs ptrace on spawned
processes, and upstream releases always report failures (BLFS lists many),
so it cannot gate the build.

## Workarounds

- `gdb-18.1-fix-crashes.patch`: a crash on `.gdb_index` sections with
  legacy-mangled Rust names (assertion builds) or undefined behaviour
  (other builds). Drop with 18.2.
