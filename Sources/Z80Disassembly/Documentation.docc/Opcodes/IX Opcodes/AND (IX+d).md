# AND (IX+d)

Bitwise AND `A` with value at `IX` plus offset.

## Overview

Performs a bitwise AND operation between the value in register `A` and the value from the memory location pointed to by the `IX` register plus the signed offset.

The `A` register is updated with the result of the bitwise AND operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A6 | AND (IX+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unset. |
| Half Carry (H) | Set. |
| Add/Subtract (N) | Unset as not a subtraction. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result of the decrement is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result of the operation is 0. Unset otherwise. |