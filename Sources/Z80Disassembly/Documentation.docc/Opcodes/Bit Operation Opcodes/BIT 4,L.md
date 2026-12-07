# BIT 4,L

Test bit 4 of `L`.

## Overview

Tests bit 4 of register `L`.

The bit test operation does not alter the contents of register `L`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 65 | BIT 4,L | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Set. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the bit being tested is 1. Unset otherwise. |
| Zero (Z) | Set if the bit being tested is 0. Unset otherwise. |