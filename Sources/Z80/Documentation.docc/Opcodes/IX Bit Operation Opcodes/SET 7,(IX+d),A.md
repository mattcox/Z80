# SET 7,(IX+d),A

Set bit 7 of memory at `IX` + offset, storing result in `A`.

## Overview

Sets bit 7 of the byte at the memory location specified by the sum of index register `IX` and the signed 8-bit offset, and stores result in register `A`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| FF | SET 7,(IX+d),A | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |