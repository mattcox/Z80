# SLA D

Shift `D` left, MSB to carry.

## Overview

Shifts the bits of register `D` one position to the left. The least significant bit is set to 0 and the most significant bit is shifted into the carry flag.

The shift operation effectively multiplies the value of `D` by 2 and stores the result back in `D`, setting the carry flag to the original most significant bit.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 22 | SLA D | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if the the most signficant bit before the operation is 1. Unset otherwise. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |