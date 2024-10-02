# BIT 0,C

Test bit 0 of `C`.

## Overview

Tests bit 0 of register `C`.

The bit test operation does not alter the contents of register `C`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 41 | BIT 0,C | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Set |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Undefined |
| Sign (S) | Undefined |
| Zero (Z) | As Defined |