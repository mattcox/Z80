# BIT 1,(IX+d)

Test bit 1 at `IX` + offset.

## Overview

Tests bit 1 of the byte at the memory location specified by the sum of index register `IX` and the signed 8-bit offset.

The bit test operation does not alter the byte at the memory location.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 48, 49, 4A, 4B, 4C, 4D, 4E, 4F | BIT 1,(IX+d) | 20 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Set |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Undefined |
| Sign (S) | Undefined |
| Zero (Z) | As Defined |