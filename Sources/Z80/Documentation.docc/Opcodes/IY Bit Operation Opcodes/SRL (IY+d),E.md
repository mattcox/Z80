# SRL (IY+d),E

Shift value at `IY` plus offset right, store in the `E` register, set MSB to 0.

## Overview

Shifts the value at the memory location pointed to by the `IY` register plus the signed offset right by one bit. The least significant bit is copied into the carry flag, and the most significant bit is set to 0.

The memory location pointed to by the `IY` register plus the signed offset is updated with the result of the shift right operation, and the result is written to the `E` register.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 3B | SRL (IY+d),E | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |