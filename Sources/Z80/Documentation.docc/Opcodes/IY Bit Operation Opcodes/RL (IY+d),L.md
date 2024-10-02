# RL (IY+d),L

Rotate value at `IY` plus offset left through carry, and store the result in `L`.

## Overview

Rotates the value at the memory location pointed to by the `IY` register plus the signed offset left through the carry flag, storing the result in the `L` register.

The most significant bit of the value at the memory location pointed to by the `IY` register plus the signed offset is moved into the carry flag, and the previous carry flag value is placed into the least significant bit of the value. The memory location is updated with the result.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 15 | RL (IY+d),L | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |