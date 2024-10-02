# RLC L

Rotate `L` left through carry.

## Overview

Rotates the bits of register `L` left through the carry flag.

The most significant bit of register `L` is copied to the carry flag and shifted into the least significant bit position.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 05 | RLC L | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |