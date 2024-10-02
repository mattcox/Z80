# RES 3,(IX+d),H

Set bit 3 of value at `IX` plus offset, storing result in `H`.

## Overview

Resets bit 3 of the value at the memory location pointed to by the `IX` register plus the signed offset to 0, and stores result in register `H`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 9C | RES 3,(IX+d),H | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |