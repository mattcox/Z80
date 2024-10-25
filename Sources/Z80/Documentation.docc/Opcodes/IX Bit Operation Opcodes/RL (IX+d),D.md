# RL (IX+d),D

Rotate value at `IX` plus offset left through carry, and store the result in `D`.

## Overview

Rotates the value at the memory location pointed to by the `IX` register plus the signed offset left through the carry flag, storing the result in the `D` register.

The most significant bit of the value at the memory location pointed to by the `IX` register plus the signed offset is moved into the carry flag, and the previous carry flag value is placed into the least significant bit of the value. The memory location is updated with the result.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 12 | RL (IX+d),D | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if the the most signficant bit before the rotation is 1. Unset otherwise. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |