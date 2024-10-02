# SLL (IY+d),B

Shift value at `IY` plus offset left, store in the `B` register, set LSB to 0.

## Overview

Shifts the value at the memory location pointed to by the `IY` register plus the signed offset left by one bit. The least significant bit is set to 0, and the most significant bit is copied into the carry flag.

The memory location pointed to by the `IY` register plus the signed offset is updated with the result of the shift left operation, and the result is written to the `B` register.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 30 | SLL (IY+d),B | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |