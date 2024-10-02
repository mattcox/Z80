# RLC E

Rotate `E` left through carry.

## Overview

Rotates the bits of register `E` left through the carry flag.

The most significant bit of register `E` is copied to the carry flag and shifted into the least significant bit position.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 03 | RLC E | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |