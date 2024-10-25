# BIT 2,A

Test bit 2 of `A`.

## Overview

Tests bit 2 of register `A`.

The bit test operation does not alter the contents of register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 57 | BIT 2,A | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Set. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the bit being tested is 1. Unset otherwise. |
| Zero (Z) | Set if the bit being tested is 0. Unset otherwise. |