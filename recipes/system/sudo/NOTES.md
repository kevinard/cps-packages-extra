# system/sudo

- Upstream: https://www.sudo.ws/
- Releases: https://www.sudo.ws/dist/
- Source: upstream download directory
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/postlfs/sudo.html

## Build

`make install` runs with `INSTALL_OWNER=` so it does not try to `chown` to root; the manifest sets the owners and the setuid mode of `usr/bin/sudo`. `--with-vardir=/var/lib/sudo` matches the shipped `tmpfiles.d` file, which creates `/var/lib/sudo` and `/run/sudo` on the system, so the staged `var` and `run` trees are removed. The recipe adds `/etc/sudoers.d/00-sudo` (`%wheel` may run anything) and a PAM file on the shared stacks: `auth include system-auth`, `account include system-account`, `session include system-session`. The stacks carry `pam_faillock`, `pam_env`, `pam_limits` and `pam_keyinit` (#31), so sudo sessions now apply `limits.conf` too, and three wrong passwords lock the account for ten minutes, as on Arch.

The manifest makes `/etc/sudoers` and `/etc/sudoers.d/00-sudo` mode 0440, as sudo's own install does; `collect` would give them 0644.

`system/sudo-rs` is a drop-in replacement (#17). It ships the same `/etc/pam.d/sudo` and `/etc/sudoers.d/00-sudo`, byte for byte, and an `/etc/sudoers` with the same rules; keep them in step when either changes. See its NOTES.md for the swap.

A `sed` rewrites `->length` accesses in `lib/iolog/hostcheck.c` to `ASN1_STRING_length()`; the reason is not recorded.

## Tests

`make check` runs. The sandbox allows `socket:netlink-route` because `check_net_ifs` lists the network interfaces.
