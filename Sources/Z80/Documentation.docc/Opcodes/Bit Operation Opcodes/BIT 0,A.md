# BIT 0,A

Test bit 0 of `A`.

## Overview

Tests bit 0 of register `A`.

The bit test operation does not alter the contents of register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 47 | BIT 0,A | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Set |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Undefined |
| Sign (S) | Undefined |
| Zero (Z) | As Defined |