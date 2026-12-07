# BIT 1,L

Test bit 1 of `L`.

## Overview

Tests bit 1 of register `L`.

The bit test operation does not alter the contents of register `L`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 4D | BIT 1,L | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Set. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the bit being tested is 1. Unset otherwise. |
| Zero (Z) | Set if the bit being tested is 0. Unset otherwise. |