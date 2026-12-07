# DEC IYH

Decrements `IYH` by one.

## Overview

Decrements the value of the high bits of register `IY` by one.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 25 | DEC IYH | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Set if there is a borrow from bit 4 to bit 3 during the decrement. Unset otherwise. |
| Add/Subtract (N) | Set as decrement is a subtraction. |
| Parity/Overflow (PV) | Set if the decrement causes an overflow, Unset otherwise. |
| Sign (S) | Set if the result of the operation is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result is 0 after being decremented. Unset otherwise. |