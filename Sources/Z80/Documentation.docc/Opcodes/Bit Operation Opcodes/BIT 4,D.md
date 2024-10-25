# BIT 4,D

Test bit 4 of `D`.

## Overview

Tests bit 4 of register `D`.

The bit test operation does not alter the contents of register `D`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 62 | BIT 4,D | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Set. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the bit being tested is 1. Unset otherwise. |
| Zero (Z) | Set if the bit being tested is 0. Unset otherwise. |