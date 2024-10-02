# RLC H

Rotate `H` left through carry.

## Overview

Rotates the bits of register `H` left through the carry flag.

The most significant bit of register `H` is copied to the carry flag and shifted into the least significant bit position.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 04 | RLC H | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |