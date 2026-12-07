# RL B

Rotate `B` left through carry.

## Overview

Rotates the value in register `B` left through the carry flag.

The most significant bit of register `B` is moved into the carry flag, and the previous carry flag value is placed into the least significant bit of register `B`. The `B` register is updated with the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 10 | RL B | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if the the most signficant bit before the rotation is 1. Unset otherwise. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |