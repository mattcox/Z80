# BIT 2,(HL)

Test bit 2 of memory at `HL`.

## Overview

Tests bit 2 of the memory pointed to by register `HL`.

The bit test operation does not alter the contents of the memory pointed to by `HL`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 56 | BIT 2,(HL) | 12 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Set |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Undefined |
| Sign (S) | Undefined |
| Zero (Z) | As Defined |