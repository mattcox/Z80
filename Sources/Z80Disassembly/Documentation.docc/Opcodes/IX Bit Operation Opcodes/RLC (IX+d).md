# RLC (IX+d)

Rotate memory at `IX` + offset left through carry.

## Overview

Rotates the bits of the byte at the memory location specified by the sum of index register `IX` and the signed 8-bit offset left through the carry flag.

The most significant bit of the byte is copied to the carry flag and shifted into the least significant bit position.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 06 | RLC (IX+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |