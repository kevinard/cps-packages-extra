#!/usr/bin/env python3
# Set the OS/2 usWeightClass of a TrueType font in place and recompute the
# table and file checksums, as a `ttx` round trip would.
# usage: set-weight-class.py FONT WEIGHT
import struct
import sys


def checksum(data):
    data += b"\0" * (-len(data) % 4)
    return sum(struct.unpack(f">{len(data) // 4}I", data)) & 0xFFFFFFFF


path, weight = sys.argv[1], int(sys.argv[2])
font = bytearray(open(path, "rb").read())
(tables,) = struct.unpack_from(">H", font, 4)
directory = {}
for i in range(tables):
    entry = 12 + 16 * i
    tag, _, offset, length = struct.unpack_from(">4sIII", font, entry)
    directory[tag] = (entry, offset, length)

entry, offset, length = directory[b"OS/2"]
struct.pack_into(">H", font, offset + 4, weight)
struct.pack_into(">I", font, entry + 4, checksum(bytes(font[offset : offset + length])))

# head.checkSumAdjustment is computed with itself set to zero.
_, head, _ = directory[b"head"]
struct.pack_into(">I", font, head + 8, 0)
struct.pack_into(">I", font, head + 8, (0xB1B0AFBA - checksum(bytes(font))) & 0xFFFFFFFF)
open(path, "wb").write(font)
