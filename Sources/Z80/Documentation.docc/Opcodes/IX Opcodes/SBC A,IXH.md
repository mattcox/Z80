# SBC A,IXH

Subtract `IXH` and carry from `A`.

## Overview

Subtracts the high bits of the value in register `IX` and the carry flag from register `A`, storing the result in register `A`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 9C | SBC A,IXH | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if there is a borrow of the most significant bit. Unset otherwise. |
| Half Carry (H) | Set if there is a borrow from bit 3 to bit 4 during the operation. Unset otherwise. |
| Add/Subtract (N) | Set indicating subtraction. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result of the subtraction is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result of the subtraction is 0. Unset otherwise. |