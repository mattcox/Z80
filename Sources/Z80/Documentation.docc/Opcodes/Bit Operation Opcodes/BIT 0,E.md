# BIT 0,E

Test bit 0 of `E`.

## Overview

Tests bit 0 of register `E`.

The bit test operation does not alter the contents of register `E`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 43 | BIT 0,E | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Set |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Undefined |
| Sign (S) | Undefined |
| Zero (Z) | As Defined |