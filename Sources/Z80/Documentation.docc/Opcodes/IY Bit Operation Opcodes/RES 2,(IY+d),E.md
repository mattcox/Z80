# RES 2,(IY+d),E

Set bit 2 of value at `IY` plus offset, storing result in `E`.

## Overview

Resets bit 2 of the value at the memory location pointed to by the `IY` register plus the signed offset to 0, and stores result in register `E`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 93 | RES 2,(IY+d),E | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |