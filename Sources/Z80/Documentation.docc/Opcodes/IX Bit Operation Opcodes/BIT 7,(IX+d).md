# BIT 7,(IX+d)

Test bit 7 at `IX` + offset.

## Overview

Tests bit 7 of the byte at the memory location specified by the sum of index register `IX` and the signed 8-bit offset.

The bit test operation does not alter the byte at the memory location.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 78, 79, 7A, 7B, 7C, 7D, 7E, 7F | BIT 7,(IX+d) | 20 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Set |
| N | Reset |
| PV | Undefined |
| S | Undefined |
| Z | As Defined |