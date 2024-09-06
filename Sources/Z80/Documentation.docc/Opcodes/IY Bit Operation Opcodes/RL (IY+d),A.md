# RL (IY+d),A

Rotate value at `IY` plus offset left through carry, and store the result in `A`.

## Overview

Rotates the value at the memory location pointed to by the `IY` register plus the signed offset left through the carry flag, storing the result in the `A` register.

The most significant bit of the value at the memory location pointed to by the `IY` register plus the signed offset is moved into the carry flag, and the previous carry flag value is placed into the least significant bit of the value. The memory location is updated with the result.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 17 | RL (IY+d),A | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |