# RES 6,(IX+d),E

Set bit 6 of value at `IX` plus offset, storing result in `E`.

## Overview

Resets bit 6 of the value at the memory location pointed to by the `IX` register plus the signed offset to 0, and stores result in register `E`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B3 | RES 6,(IX+d),E | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |