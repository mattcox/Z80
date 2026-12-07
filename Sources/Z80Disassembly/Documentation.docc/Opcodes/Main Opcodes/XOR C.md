# XOR C

XOR `C` with `A`, result in `A`.

## Overview

Performs a bitwise XOR operation between register `C` and register `A`, storing the result in `A`.

Each bit of the result is set to 1 if the corresponding bits of `A` and `C` are different, otherwise it is set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A9 | XOR C | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unset. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Unset as not a subtraction. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result of the operation is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result of the operation is 0. Unset otherwise. |