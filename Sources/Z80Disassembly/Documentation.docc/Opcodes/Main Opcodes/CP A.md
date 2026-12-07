# CP A

Compare `A` with `A`.

## Overview

Compares the value of register `A` with the value in register `A`.

The comparison is performed by subtracting the value of `A` from `A` and setting the flags accordingly without storing the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| BF | CP A | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Half Carry (H) | Set if there is a borrow during the comparsion. Unset otherwise. |
| Add/Subtract (N) | Set as comparison is a subtraction. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result of the comparison is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result of the comparison is 0, meaning the A register is equal to value being compared. |