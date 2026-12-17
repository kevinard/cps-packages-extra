# library/hyprutils

- Upstream: https://github.com/hyprwm/hyprutils
- Releases: https://github.com/hyprwm/hyprutils/releases
- Source: GitHub's archive of the release tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/hyprutils

## Tests

Upstream enables its GoogleTest suite only in a Debug build, and builds it
with ASan and coverage instrumentation, which also instruments the library.
The recipe therefore builds the tests in a second, Debug build tree
(`build-tests`) and runs them there; the installed library comes from the
Release tree.

## Workarounds

The ASan build's LeakSanitizer stops the test process's threads with
`ptrace` before scanning for leaks, and aborts when the sandbox refuses
it (first at gtest test discovery), so the recipe allows `syscall:ptrace`.
