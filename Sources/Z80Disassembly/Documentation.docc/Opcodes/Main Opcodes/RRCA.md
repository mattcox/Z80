# RRCA

Rotate `A` right.

## Overview

Rotate the contents of the `A` register right.

Bit 0 of the `A` register is moved to the carry flag and to bit 7 of `A`. The contents of the `A` register are shifted one position to the right.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 0F | RRCA | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if the least signficant bit before the rotation is 1. Unset otherwise. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |