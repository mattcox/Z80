# RL D

Rotate `D` left through carry.

## Overview

Rotates the value in register `D` left through the carry flag.

The most significant bit of register `D` is moved into the carry flag, and the previous carry flag value is placed into the least significant bit of register `D`. The `D` register is updated with the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 12 | RL D | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |