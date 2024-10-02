# SLL A

Shift `A` left, set LSB to 0.

## Overview

Shifts the value in register `A` left by one bit. The least significant bit is set to 0, and the most significant bit is copied into the carry flag.

The value in register `A` is updated with the result of the shift left operation.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 37 | SLL A | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |