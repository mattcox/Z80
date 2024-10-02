# SET 6,(IY+d),B

Set bit 6 of memory at `IY` + offset, storing result in `B`.

## Overview

Sets bit 6 of the byte at the memory location specified by the sum of index register `IY` and the signed 8-bit offset, and stores result in register `B`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| F0 | SET 6,(IY+d),B | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |