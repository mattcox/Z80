# RES 4,(IX+d),A

Set bit 4 of value at `IX` plus offset, storing result in `A`.

## Overview

Resets bit 4 of the value at the memory location pointed to by the `IX` register plus the signed offset to 0, and stores result in register `A`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A7 | RES 4,(IX+d),A | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |