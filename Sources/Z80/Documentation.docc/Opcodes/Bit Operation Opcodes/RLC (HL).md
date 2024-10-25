# RLC (HL)

Rotate memory at `HL` left through carry.

## Overview

Rotates the bits of the memory pointed to by register `HL` left through the carry flag.

The most significant bit of the memory is copied to the carry flag and shifted into the least significant bit position.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 06 | RLC (HL) | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |