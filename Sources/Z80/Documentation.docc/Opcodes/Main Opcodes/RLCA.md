# RLCA

Rotate `A` left.

## Overview

Rotate the contents of the `A` register left.

Bit 7 of the `A` register is moved to the carry flag and to bit 0 of `A`. The contents of the `A` register are shifted one position to the left.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 07 | RLCA | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if the most signficant bit before the rotation is 1. Unset otherwise. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |