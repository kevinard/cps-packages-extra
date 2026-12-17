# library/libobjc2

The recipe builds the GNUstep Objective-C runtime with Canopa's Clang and
runs its CTest suite. Upstream's CMake build requests robin-map 1.4.0.
The recipe pins that header-only dependency and passes its local source to
FetchContent for the offline build. The fast-path allocation test casts
the deliberate wrong-class return to the declared subclass type for
current Clang.
[libobjc2 sources](https://github.com/gnustep/libobjc2/releases/tag/v2.3) · [robin-map sources](https://github.com/Tessil/robin-map/tree/v1.4.0)
