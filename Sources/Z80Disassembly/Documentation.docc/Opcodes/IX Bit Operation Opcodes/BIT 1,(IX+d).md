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
| Carry (C) | No Change. |
| Half Carry (H) | Set. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the bit being tested is 1. Unset otherwise. |
| Zero (Z) | Set if the bit being tested is 0. Unset otherwise. |