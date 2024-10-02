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
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |