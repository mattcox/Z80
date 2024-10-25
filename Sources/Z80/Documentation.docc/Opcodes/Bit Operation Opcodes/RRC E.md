# RRC E

Rotate `E` right through carry.

## Overview

Rotates the bits of register `E` right through the carry flag.

The least significant bit of register `E` is copied to the carry flag and shifted into the most significant bit position.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 0B | RRC E | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if the the least signficant bit before the rotation is 1. Unset otherwise. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |