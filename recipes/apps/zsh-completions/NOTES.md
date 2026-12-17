# apps/zsh-completions

- Upstream: https://github.com/zsh-users/zsh-completions
- Releases: https://github.com/zsh-users/zsh-completions/tags
- Source: GitHub's archive of the tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/zsh-completions

## Build

The completion functions go to `/usr/share/zsh/site-functions`, which
Zsh's default `fpath` includes. `_tmuxp` is removed, as in Arch, because
tmuxp installs its own.
