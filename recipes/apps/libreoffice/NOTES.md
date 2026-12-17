# apps/libreoffice

LibreOffice Fresh uses the Document Foundation's source and HTML help
archives. The recipe pins external tarballs from the Foundation's build
mirror so the build can run offline. It uses Canopa's GTK 3, CUPS,
GStreamer and Python for desktop integration, printing, media and
macros. Hunspell and hyphenation patterns come from system packages.
Java, the SDK and the Qt frontends are disabled.
[LibreOffice source releases](https://download.documentfoundation.org/libreoffice/src/) · [Arch recipe](https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-fresh)

The recipe checks the staged program by converting a text document to
PDF in a private headless profile.

`make distro-pack-install` runs `ooinstall`, which deletes `DESTDIR`
before installing. That fails on the `/out` mount point, so the recipe
installs to a staging directory under `/build` and copies it to
`DESTDIR`.
