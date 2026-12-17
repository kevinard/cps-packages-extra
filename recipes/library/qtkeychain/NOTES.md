# library/qtkeychain

- Upstream: https://github.com/frankosterfeld/qtkeychain
- Releases: https://github.com/frankosterfeld/qtkeychain/releases
- Source: GitHub's archive of the release tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/qtkeychain (`qtkeychain-qt6`)

## Build

Qt 6. On Linux it talks to the Secret Service through libsecret, which it
loads at run time; configure still requires `libsecret-1` for its headers,
so `library/libsecret` is in the toolchain with GLib.

## Tests

Not run: the one test (`autotest/basic`) stores and reads a password through
a running Secret Service or KWallet, which the sandbox does not have.
