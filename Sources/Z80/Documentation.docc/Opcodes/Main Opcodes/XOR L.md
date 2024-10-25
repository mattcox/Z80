# XOR L

XOR `L` with `A`, result in `A`.

## Overview

Performs a bitwise XOR operation between register `L` and register `A`, storing the result in `A`.

Each bit of the result is set to 1 if the corresponding bits of `A` and `L` are different, otherwise it is set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| AD | XOR L | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unset. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Unset as not a subtraction. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result of the operation is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result of the operation is 0. Unset otherwise. |