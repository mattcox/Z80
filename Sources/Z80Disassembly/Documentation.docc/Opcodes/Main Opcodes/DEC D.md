# DEC D

Decrement `D` by one.

## Overview

Decrements the value of register `D` by one.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 15 | DEC D | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Set if there is a borrow from bit 4 to bit 3 during the decrement. Unset otherwise. |
| Add/Subtract (N) | Set as decrement is a subtraction. |
| Parity/Overflow (PV) | Set if the decrement causes an overflow, Unset otherwise. |
| Sign (S) | Set if the result of the decrement is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result is 0 after being decremented. Unset otherwise. |