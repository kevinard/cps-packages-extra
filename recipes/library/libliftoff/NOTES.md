# library/libliftoff

- Upstream: https://gitlab.freedesktop.org/emersion/libliftoff
- Releases: https://gitlab.freedesktop.org/emersion/libliftoff/-/tags
- Source: GitLab's archive of the `v0.5.0` tag.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/libliftoff.html

## Tests

`ninja test` runs. The tests call `liftoff_output_apply` with the
default 1 ms allocation deadline and fail when the machine is busy
("Deadline exceeded"); the script edits `test/test_*.c` to pass no
deadline, as upstream's `test/bench.c` does. The library keeps its
default.
