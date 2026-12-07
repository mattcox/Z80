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
| Carry (C) | Unset. |
| Half Carry (H) | Set. |
| Add/Subtract (N) | Unset as not a subtraction. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result of the decrement is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result of the operation is 0. Unset otherwise. |