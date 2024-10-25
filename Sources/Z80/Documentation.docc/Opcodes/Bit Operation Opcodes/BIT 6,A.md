# BIT 6,A

Test bit 6 of `A`.

## Overview

Tests bit 6 of register `A`.

The bit test operation does not alter the contents of register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 77 | BIT 6,A | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Set. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the bit being tested is 1. Unset otherwise. |
| Zero (Z) | Set if the bit being tested is 0. Unset otherwise. |