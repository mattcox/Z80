# BIT 5,C

Test bit 5 of `C`.

## Overview

Tests bit 5 of register `C`.

The bit test operation does not alter the contents of register `C`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 69 | BIT 5,C | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Set. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the bit being tested is 1. Unset otherwise. |
| Zero (Z) | Set if the bit being tested is 0. Unset otherwise. |