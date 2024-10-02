# BIT 0,B

Test bit 0 of `B`.

## Overview

Tests bit 0 of register `B`.

The bit test operation does not alter the contents of register `B`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 40 | BIT 0,B | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Set |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Undefined |
| Sign (S) | Undefined |
| Zero (Z) | As Defined |