# SRL (IX+d),L

Shift value at `IX` plus offset right, store in the `L` register, set MSB to 0.

## Overview

Shifts the value at the memory location pointed to by the `IX` register plus the signed offset right by one bit. The least significant bit is copied into the carry flag, and the most significant bit is set to 0.

The memory location pointed to by the `IX` register plus the signed offset is updated with the result of the shift right operation, and the result is written to the `L` register.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 3D | SRL (IX+d),L | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |