# RR L

Rotate `L` right through carry.

## Overview

Rotates the value in register `L` right through the carry flag.

The least significant bit of register `L` is moved into the carry flag, and the previous carry flag value is placed into the most significant bit of register `L`. The `L` register is updated with the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 1D | RR L | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |