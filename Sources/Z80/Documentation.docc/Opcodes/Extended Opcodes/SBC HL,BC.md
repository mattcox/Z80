# SBC HL,BC

Subtract `BC` and carry from `HL`.

## Overview

Subtracts the value in register `BC` and the carry flag from register `HL`, storing the result in register `HL`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 42 | SBC HL,BC | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if there is a borrow of the most significant bit. Unset otherwise. |
| Half Carry (H) | Set if there is a borrow from bit 11 to bit 12 during the operation. Unset otherwise. |
| Add/Subtract (N) | Set indicating subtraction. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result of the subtraction is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result of the subtraction is 0. Unset otherwise. |