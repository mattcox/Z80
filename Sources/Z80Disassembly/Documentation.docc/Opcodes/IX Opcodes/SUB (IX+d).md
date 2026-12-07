# SUB (IX+d)

Subtract value at `IX` plus offset from `A`.

## Overview

Subtracts the value from the memory location pointed to by the `IX` register plus the signed offset from register `A`.

The `A` register is updated with the result of the subtraction.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 96 | SUB (IX+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if there is a borrow of the least significant bit. Unset otherwise. |
| Half Carry (H) | Set if there is a borrow from bit 4 to bit 3 during the operation. Unset otherwise. |
| Add/Subtract (N) | Set indicating subtraction. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result of the subtraction is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result of the subtraction is 0. Unset otherwise. |