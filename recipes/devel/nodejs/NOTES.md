# devel/nodejs

- Upstream: https://nodejs.org/
- Releases: https://nodejs.org/dist/
- Source: Node.js's release server. This recipe tracks the 26.x LTS series.
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/general/nodejs.html

## Build

BLFS's shared libraries and system ICU. Node 26.14 includes the V8 changes
for ICU 79. OpenSSL uses the system CA store. The runtime and headers go in
`devel/nodejs`, and the CLI shipped with the source goes in `devel/npm`.

`0001-ada-shared-simdutf.patch` gates `deps/ada/ada.gyp`'s dependency on the
bundled `simdutf` target behind `node_shared_simdutf=="false"`, matching
`v8.gyp` and `merve.gyp`. Without it, `--shared-simdutf` statically linked
bundled simdutf 7.7.0 into `node` alongside system `libsimdutf` 9.5.0,
causing `merve` to segfault on a vtable mismatch when ESM imports CommonJS.

The recipe opts out of GCC LTO (`-fno-lto`) because V8's top-level assembly
symbol `PushAllRegistersAndIterateStack` fails to link across LTO partitions
in `mksnapshot`.

## Tests

Run the upstream assertion, hash, HTTP, ICU and zlib tests with the built
runtime, plus a dynamic ESM import of a CommonJS module to exercise `merve`
against system `libsimdutf`. The full suite includes host-specific and
network-dependent tests. The installed npm launcher checks that it resolves
the staged Node binary.
