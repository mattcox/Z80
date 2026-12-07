# BIT 6,H

Test bit 6 of `H`.

## Overview

Tests bit 6 of register `H`.

The bit test operation does not alter the contents of register `H`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 74 | BIT 6,H | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Set. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the bit being tested is 1. Unset otherwise. |
| Zero (Z) | Set if the bit being tested is 0. Unset otherwise. |