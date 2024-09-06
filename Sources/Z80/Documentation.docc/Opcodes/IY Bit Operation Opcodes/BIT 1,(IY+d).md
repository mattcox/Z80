# BIT 1,(IY+d)

Test bit 1 at `IY` + offset.

## Overview

Tests bit 1 of the byte at the memory location specified by the sum of index register `IY` and the signed 8-bit offset.

The bit test operation does not alter the byte at the memory location.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 48, 49, 4A, 4B, 4C, 4D, 4E, 4F | BIT 1,(IY+d) | 20 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Set |
| N | Reset |
| PV | Undefined |
| S | Undefined |
| Z | As Defined |