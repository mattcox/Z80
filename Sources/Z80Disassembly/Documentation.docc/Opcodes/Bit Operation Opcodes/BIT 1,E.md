# BIT 1,E

Test bit 1 of `E`.

## Overview

Tests bit 1 of register `E`.

The bit test operation does not alter the contents of register `E`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 4B | BIT 1,E | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Set. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the bit being tested is 1. Unset otherwise. |
| Zero (Z) | Set if the bit being tested is 0. Unset otherwise. |