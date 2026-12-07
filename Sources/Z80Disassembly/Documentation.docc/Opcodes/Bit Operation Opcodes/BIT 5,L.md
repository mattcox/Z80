# BIT 5,L

Test bit 5 of `L`.

## Overview

Tests bit 5 of register `L`.

The bit test operation does not alter the contents of register `L`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 6D | BIT 5,L | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Set. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the bit being tested is 1. Unset otherwise. |
| Zero (Z) | Set if the bit being tested is 0. Unset otherwise. |