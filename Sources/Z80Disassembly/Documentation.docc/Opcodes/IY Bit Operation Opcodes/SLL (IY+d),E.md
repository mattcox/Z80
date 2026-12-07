# SLL (IY+d),E

Shift value at `IY` plus offset left, store in the `E` register, set LSB to 0.

## Overview

Shifts the value at the memory location pointed to by the `IY` register plus the signed offset left by one bit. The least significant bit is set to 0, and the most significant bit is copied into the carry flag.

The memory location pointed to by the `IY` register plus the signed offset is updated with the result of the shift left operation, and the result is written to the `E` register.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 33 | SLL (IY+d),E | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if the the most signficant bit before the operation is 1. Unset otherwise. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |