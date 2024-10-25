# RR H

Rotate `H` right through carry.

## Overview

Rotates the value in register `H` right through the carry flag.

The least significant bit of register `H` is moved into the carry flag, and the previous carry flag value is placed into the most significant bit of register `H`. The `H` register is updated with the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 1C | RR H | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if the the least signficant bit before the rotation is 1. Unset otherwise. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |