# BIT 0,H

Test bit 0 of `H`.

## Overview

Tests bit 0 of register `H`.

The bit test operation does not alter the contents of register `H`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 44 | BIT 0,H | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Set |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Undefined |
| Sign (S) | Undefined |
| Zero (Z) | As Defined |