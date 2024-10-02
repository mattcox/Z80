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
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |