# BIT 0,D

Test bit 0 of `D`.

## Overview

Tests bit 0 of register `D`.

The bit test operation does not alter the contents of register `D`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 42 | BIT 0,D | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Set |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Undefined |
| Sign (S) | Undefined |
| Zero (Z) | As Defined |