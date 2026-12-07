# CP IXH

Compare `A` with `IXH`.

## Overview

Compares the value of the high bits in register `IX` with the value in register `A`.

The comparison is performed by subtracting the high bits of `IX` from `A` and setting the flags accordingly without storing the result.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| BC | CP IXH | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Half Carry (H) | Set if there is a borrow during the comparsion. Unset otherwise. |
| Add/Subtract (N) | Set as comparison is a subtraction. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result of the comparison is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result of the comparison is 0, meaning the A register is equal to value being compared. |