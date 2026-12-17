# devel/ruby

- Upstream: https://www.ruby-lang.org/
- Releases: https://www.ruby-lang.org/en/downloads/releases/
- Source: cache.ruby-lang.org, upstream's download server
- Book: https://www.linuxfromscratch.org/blfs/view/svn/general/ruby.html

Written for this tree for `library/tidy-html5`'s regression tests, whose
driver is a Ruby script. It follows the BLFS development book
(r13.1-767), Ruby 4.0.10.

## Build

The book's configure options. YJIT and ZJIT, which the book lists as
optional, need Rust and are not built. Tk, Valgrind and Berkeley DB are
left out, as the book allows. The bundled gems (`gems/bundled_gems`,
including minitest, test-unit, rake and bundler) install with Ruby.

## Tests

The script runs the targets of `make check` with `make -k`: `test` (the
bootstrap and basic tests), `test-tool`, `test-all` and `test-spec`
(ruby/spec). `test-syntax-suggest` runs on its own after them: its
prepare step installs RSpec from rubygems.org, so the script skips that
step (`PREPARE_SYNTAX_SUGGEST=`), copies the toolchain's `rspec` binstub
to `.bundle/bin`, where the step would put it, and points `GEM_PATH` at
the toolchain's gems (on make's command line: `common.mk` clears it).
`library/ruby-rspec` needs Ruby, so it is a bootstrap request, and a
build without it skips this target. The tests serve on loopback, so the
sandbox allows inet sockets, and `Socket.getifaddrs` needs a
netlink-route socket. The toolchain adds `system/tzdata` for
`TestTimeTZ`, `system/iana-etc` for the `/etc/services` lookups in the
Addrinfo tests, and `system/procps-ng` for the specs that run `ps` and
`pgrep`.

Results: `test` passes all 2046 bootstrap tests and the basic tests,
`test-tool` 205 tests (44 skips), `test-all` 33555 tests (360 skips),
`test-spec` 33788 examples.

The sandbox maps only the build user and group, so chown, setuid and
setgid to other ids fail with EINVAL rather than the EPERM the tests
expect, and the build user owns the toolchain's `/etc/passwd`. Its
seccomp filter answers EPERM for socket families it denies. The script
skips the affected tests.

`test-all` reads a test-only excludes directory through the `EXCLUDES`
variable, beside upstream's `test/.excludes`:

- `TestFileUtils`: `test_chown`, `test_chown_R`,
  `test_chown_R_without_permission`, `test_chown_without_permission`,
  `test_chown_dir_group_ownership_not_recursive`, `test_chown_noop`
  (chown to a supplementary group).
- `TestPathname`: `test_chown`, `test_lchown` (chown to root).
- `TestProcess`: `test_execopts_uid`, `test_execopts_gid` (spawn with
  another uid or gid).

`test-spec` gets `-E` filters through `SPECOPTS`:

- `UDPSocket.new` and `UDPSocket#initialize` "raises
  Errno::EAFNOSUPPORT or Errno::EPROTONOSUPPORT ..." (the seccomp
  filter answers EPERM).
- `File.owned?` and `File::Stat#owned?` "returns false ... not owned by
  the user" (they check `/etc/passwd`).
- `Process.uid=`, `Process.euid=` and `Process.egid=` "raises
  Errno::ERPERM if run by a non ..." (EINVAL).
- `File.grpowned?`, `FileTest.grpowned?` and `File::Stat#grpowned?`
  "takes non primary groups into account" (chown to a supplementary
  group).
