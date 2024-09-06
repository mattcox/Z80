# BIT 3,(IY+d)

Test bit 3 at `IY` + offset.

## Overview

Tests bit 3 of the byte at the memory location specified by the sum of index register `IY` and the signed 8-bit offset.

The bit test operation does not alter the byte at the memory location.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 58, 59, 5A, 5B, 5C, 5D, 5E, 5F | BIT 3,(IY+d) | 20 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Set |
| N | Reset |
| PV | Undefined |
| S | Undefined |
| Z | As Defined |