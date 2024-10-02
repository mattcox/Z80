# XOR IYH

XOR `IYH` with `A`, result in `A`.

## Overview

Performs a bitwise XOR operation between the high bits of register `IY` and register `A`, storing the result in `A`.

Each bit of the result is set to 1 if the corresponding bits of `A` and the high bits of `IY` are different, otherwise it is set to 0.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| AC | XOR IYH | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Reset |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |