# ADD A,IYH

Adds `IYH` to `A`.

## Overview

Adds the value in the high bits of the `IY` register to the `A` register.

The `A` register is updated with the result of the addition.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 84 | ADD A,IYH | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if there is a carry of the most significant bit. Unset otherwise. |
| Half Carry (H) | Set if there is a carry from bit 3 to bit 4 during the operation. Unset otherwise. |
| Add/Subtract (N) | Unset indicating addition. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result of the addition is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result of the addition is 0. Unset otherwise. |