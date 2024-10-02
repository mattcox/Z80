# AND IYH

Bitwise AND `A` with `IYH`.

## Overview

Performs a bitwise AND operation between the value in register `A` and the high bits of the value in register `IY`.

The `A` register is updated with the result of the bitwise AND operation.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A4 | AND IYH | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Reset |
| Half Carry (H) | Set |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |