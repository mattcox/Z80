# BIT 1,(HL)

Test bit 1 of memory at `HL`.

## Overview

Tests bit 1 of the memory pointed to by register `HL`.

The bit test operation does not alter the contents of the memory pointed to by `HL`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 4E | BIT 1,(HL) | 12 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Set |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Undefined |
| Sign (S) | Undefined |
| Zero (Z) | As Defined |