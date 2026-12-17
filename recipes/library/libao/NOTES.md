# library/libao

- Upstream: https://xiph.org/ao/
- Releases: https://downloads.xiph.org/releases/ao/
- Source: Xiph.Org's download server.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/multimedia/libao.html

## Build

As the book does, the script adds `#include <time.h>` to the PulseAudio
plugin's source. It then makes every installed directory mode 755; the
reason is not recorded.

## Tests

None run: the book gives no test suite.
