# BIT 4,B

Test bit 4 of `B`.

## Overview

Tests bit 4 of register `B`.

The bit test operation does not alter the contents of register `B`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 60 | BIT 4,B | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Set. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the bit being tested is 1. Unset otherwise. |
| Zero (Z) | Set if the bit being tested is 0. Unset otherwise. |