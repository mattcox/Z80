# RRC (IY+d),B

Rotate memory at `IY` + offset right through carry and store in `B`.

## Overview

Rotates the bits of the byte at the memory location specified by the sum of index register `IY` and the signed 8-bit offset right through the carry flag, and store in register `B`.

The least significant bit of the byte is copied to the carry flag and shifted into the most significant bit position.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 08 | RRC (IY+d),B | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |