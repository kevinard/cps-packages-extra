# devel/shader-slang

- Upstream: https://shader-slang.org/
- Releases: https://github.com/shader-slang/slang/releases
- Source: the release tag and the exact upstream submodule commits it pins.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/shader-slang

## Build

Build the standalone compiler and its libraries using Canopa's LZ4,
glslang, SPIR-V Tools and the Vulkan and SPIR-V headers. Slang's glslang
module provides the SPIR-V optimizer. The Lua submodule builds the code
generator. The graphics, DXIL, interpreter, language server and example
targets are disabled, so the build needs no driver or downloaded toolchain.

## Tests

Compile a vertex shader to GLSL and SPIR-V with the staged compiler.
The upstream graphics test harness needs the optional graphics targets
and a driver.
