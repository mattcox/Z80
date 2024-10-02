# SRA (IY+d),H

Shift value at `IY` plus offset right, stores in `H`, retain MSB.

## Overview

Shifts the value at the memory location pointed to by the `IY` register plus the signed offset right by one bit, storing the result in the `H` register. The least significant bit is copied into the carry flag, and the most significant bit remains unchanged.

The memory location pointed to by the `IY` register plus the signed offset is updated with the result of the shift right operation.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 2C | SRA (IY+d),H | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |