# RES 0,(IY+d),A

Set bit 0 of value at `IY` plus offset, storing result in `A`.

## Overview

Resets bit 0 of the value at the memory location pointed to by the `IY` register plus the signed offset to 0, and stores result in register `A`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 87 | RES 0,(IY+d),A | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |