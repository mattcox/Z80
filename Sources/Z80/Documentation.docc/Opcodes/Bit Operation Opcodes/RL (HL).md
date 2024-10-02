# RL (HL)

Rotate value at `HL` left through carry.

## Overview

Rotates the value at the memory location pointed to by the `HL` register left through the carry flag.

The most significant bit of the value at the memory location pointed to by the `HL` register is moved into the carry flag, and the previous carry flag value is placed into the least significant bit of the value. The memory location is updated with the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 16 | RL (HL) | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |